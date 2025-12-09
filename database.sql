CREATE DATABASE IF NOT EXISTS toronto_sports;

USE toronto_sports;

CREATE TABLE IF NOT EXISTS teams (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    image_url TEXT
);

INSERT INTO teams (title, description, image_url) VALUES 
('Toronto Blue Jays', "The Toronto Blue Jays are Canada's only Major League Baseball team, based at the Rogers Centre in downtown Toronto. They won back-to-back World Series titles in 1992 and 1993.", "https://images.unsplash.com/photo-1557671498-c6947a1c80e3"),
('Toronto Maple Leafs', "The Toronto Maple Leafs are one of the Original Six teams in the National Hockey League. Founded in 1917, they are one of the most storied and beloved hockey franchises.", "https://media.d3.nhle.com/image/private/t_ratio16_9-size60-c_pad/prd/vpouwdmgpox4ckqaupzs.jpg"),
('Toronto Argonauts', "The Toronto Argonauts are a professional Canadian football team that competes in the Canadian Football League (CFL). Established in 1873.", "https://cdn.3downnation.com/wp-content/uploads/2025/09/argos-sept-15-scaled.jpg"),
('Toronto Raptors', "The Toronto Raptors are the only NBA team from Canada. Founded in 1995, they became a source of national pride after winning their first NBA Championship in 2019.", "https://images.unsplash.com/photo-1533923156502-be31530547c4"),
('Toronto FC', "Toronto FC is a professional soccer team that competes in Major League Soccer (MLS). The club was founded in 2006 and plays its home matches at BMO Field.", "https://images.mlssoccer.com/image/private/t_editorial_landscape_12_desktop/prd-league/aefdmuead0mxnpss2fko.jpg"),
('Toronto Rock', "The Toronto Rock is a professional lacrosse team that competes in the National Lacrosse League (NLL). Known for their tough play and loyal fans.", "https://smartcdn.gprod.postmedia.digital/torontosun/wp-content/uploads/2022/05/DSC_7103-scaled-e1653188296134.jpg");