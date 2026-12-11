INSERT INTO users (id, email, password_hash)
VALUES (1, 'demo@parking.local', 'demo-placeholder-account')
ON CONFLICT (id) DO NOTHING;

SELECT setval(
    pg_get_serial_sequence('users', 'id'),
    COALESCE((SELECT MAX(id) FROM users), 1),
    true
);

INSERT INTO parkings (id, name, address, district, city, price_per_hour, total_spots, features, highlight, illustration)
VALUES
    ('P', 'Parking Rynek Północ', 'ul. Kiełbaśnicza 12, Wrocław', 'Stare Miasto', 'Wrocław', 8.00, 80, '["Monitoring 24/7", "Zadaszony", "Ładowanie EV"]'::jsonb, 'Najczęściej wybierany', 'center'),
    ('D', 'Parking Dworzec Centrum', 'ul. Piłsudskiego 98, Wrocław', 'Dworzec Główny', 'Wrocław', 6.00, 110, '["Monitoring 24/7", "Dostęp 24/7"]'::jsonb, 'Blisko dworca', 'station'),
    ('S', 'Parking Sky Tower', 'ul. Powstańców Śląskich 95, Wrocław', 'Krzyki', 'Wrocław', 7.00, 120, '["Zadaszony", "Monitoring 24/7", "Dostęp 24/7"]'::jsonb, 'Parking podziemny', 'tower'),
    ('G', 'Parking Grunwaldzki', 'pl. Grunwaldzki 10, Wrocław', 'Śródmieście', 'Wrocław', 5.00, 70, '["Dostęp 24/7", "Ładowanie EV"]'::jsonb, 'Dobra cena', 'square'),
    ('M', 'Parking Magnolia Zachód', 'ul. Legnicka 58, Wrocław', 'Fabryczna', 'Wrocław', 4.00, 160, '["Monitoring 24/7", "Dostęp 24/7"]'::jsonb, 'Najniższa cena', 'garden'),
    ('H', 'Parking Hala Wschód', 'ul. Wystawowa 1, Wrocław', 'Zalesie', 'Wrocław', 5.00, 90, '["Dostęp 24/7", "Monitoring 24/7"]'::jsonb, 'Blisko atrakcji', 'arena')
ON CONFLICT (id) DO NOTHING;

INSERT INTO parking_spots (parking_id, spot_number)
SELECT p.id, gs
FROM parkings p
CROSS JOIN LATERAL generate_series(1, p.total_spots) AS gs
ON CONFLICT (parking_id, spot_number) DO NOTHING;
