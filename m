Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798868983;
	b=cZ5AI3CAdDMCfuewA8MqEGc7E39W05LMjhVzVq5JBbInx9CnDKXOFVq8wc1FLy1z1r+V
	 L/NJkpiD7fWP8VjEPeWoh6OSqj29u9PO0FcUf4KZa3oP/tVcd+4JnB+dzPZeiq3+U4aSH
	 dPk/lGJALWeiAHgQ/P6LJcYljZ/IXtAExzhlatGCCW/ct98KSz0mI22PxZswytqjnChAv
	 17LUJYxN5ffmicuU940sVgm6nYbpjflnHjtgZoQbrgzCnGnSy3Pwi3u9Sq9H+VrKdciQI
	 uIUyHlQKXk7AbrLGJRGUSTXNj49+cXymkIEdABhzEavqPhu0o1tgqY0e6vJ4oh8YvyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798868983;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=QSEiSiu9MSvYNIu5MSQKnvgOao3PXMAV+HFoy/fKHi0=;
	b=nuy5nx0t1obPcQc2+5STwiHR35CA736KuCdhiyp34GhqAYceQkVQ9lawVfTC6aJjQSvC
	 tMEIXimDZknxTMkelPKeM8wl39JALhwdfTSkhSR7aFeL66yNF2C6Pt3Xc8kJyITRvH33Y
	 cYyV2/UrCRwPZWSJJKV+8knaNwe7fcH/C4EuqtxQVSs3r5u0w1cwEBnwZLwvA7kEvGxE0
	 DzDYf4+VkfqX18d2VY0XvDqgTF6SPFtRtIPYuAn+KiDOmJ4L+dePOpU+MWzNMBeyzOBZy
	 RXCR9AROEG+seZqevnGqWsokYezZzWeMxt8/SuOkOyupRDZ878tiJc8JCTLmxV72rKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alanhan.org;
	spf=pass smtp.mailfrom=rsend.alanhan.org;
	dkim=pass header.d=alanhan.org header.i=@alanhan.org header.a=rsa-sha256 header.s=resend header.b="MHwU/3OO";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b="SwmqyQ/x";
	arc=none smtp.remote-ip=54.240.11.27
Received: from a11-27.smtp-out.amazonses.com (a11-27.smtp-out.amazonses.com [54.240.11.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0217606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 05:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0217606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alanhan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.alanhan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alanhan.org header.i=@alanhan.org header.a=rsa-sha256 header.s=resend header.b=MHwU/3OO;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=SwmqyQ/x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=alanhan.org; t=1798868981;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=SrQtP1Ni2FQ9WB5XqGwrqRk/Yd19yHEboBVxguzc7PI=;
	b=MHwU/3OOwmwDsF+eepW/BdM1BS5zQy2/2WrLWkR+kB8JSBaSqxVlOPd+MFShg7EP
	t+31gtaiRLSxkGiQ5deov866SYP3OmNCQulHtH0hmZJgve9L0UVQnO2ddPwwlgYKG0F
	zBvt54B/A/lLA3arNcWL4KjSC9MuKeHQYeTzubDE=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798868981;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=SrQtP1Ni2FQ9WB5XqGwrqRk/Yd19yHEboBVxguzc7PI=;
	b=SwmqyQ/xuJpwbxgdN18FXxh3UOCVv4Y2eagPvpP+Z1AwyfJPHxdI6OW7fFyT15eF
	YkiR0dHp1vKW1oc0PdIRIPxsb0RSkqBF6e/JaosX/UKqs6L/KVyseUL4O/1JQr9DFu/
	k1TyHYNWnXQqV2E4wuc/e8hfl5j2rmg5WE8btCfw=
X-Mailer: git-send-email 2.56.1
From: Alan Han <mail@alanhan.org>
To: linux-bluetooth@vger.kernel.org
Cc: Alan Han <mail@alanhan.org>
Subject: [PATCH BlueZ] monitor: Fix SMP pairing fields over BR/EDR
Message-ID: <010001a2d4f256a0-a923070c-3506-4684-be2c-e6d5936db80a-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 2 Jan 2027 05:49:41 +0000
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.vgFXeSiVAt85GvfAmBVNT+6EzY7IJhDkXKFYpe4AC6OSZFitnVkZWhhNHfdAxX0OyTrlG12MGuIKmfQHgjCVheXJ5Kh2pOdeL/Uw/ghMs4hDUC5pskvI6gEHDkfwgKCPANbxf49hQXifap5BFB8RSiwWinWLqMkqzAYfR1RypOo=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2027.01.02-54.240.11.27

An SMP Pairing Request with AuthReq 0x20 on CID 0x0007 shows up as
Legacy even on an encrypted BR/EDR Secure Connections link.

For Pairing Request and Response over BR/EDR, decode only CT2 in
AuthReq and label IO capability and OOB data as reserved. Keep the
raw values visible (Core, Vol 3, Part H, sections 3.5.1 and 3.5.2).

Fixes: b05fb44583e0 ("monitor: Add SMP over BR/EDR decoding")
Assisted-by: Codex:GPT-6
---
 monitor/l2cap.c | 27 +++++++++++++++++++++---=
---
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/monitor/l2cap.c b/monitor/l2cap.c
index c9e71215b..ec7f37a7a =
100644
--- a/monitor/l2cap.c
+++ b/monitor/l2cap.c
@@ -2747,13 +2747,29 @@ =
static void print_smp_key_dist(const char *label, uint8_t dist)
 	print_field("%s: %s(0x%2.2x)", label, str, dist);
 }
=20
+static void print_smp_pairing_features(uint16_t cid, uint8_t io_capa,
+					uint8_t oob_data, uint8_t auth_req)
+{
+	/* Core, Vol 3, Part H, =
sections 3.5.1 and 3.5.2 */
+	if (cid =3D=3D 0x0007) {
+		print_field("IO capability: Reserved (0x%2.2x)", io_capa);
+		print_field("OOB data: Reserved (0x%2.2x)", oob_data);
+		print_field("Authentication requirement: %s (0x%2.2x)",
+				auth_req & 0x20 ? "CT2" : "No CT2", auth_req);
+		return;
+	}
+
+	print_smp_io_capa(io_capa);
+	print_smp_oob_data(oob_data);
+	print_smp_auth_req(auth_req);
+}
+
 static void smp_pairing_request(const=
 struct l2cap_frame *frame)
 {
 	const struct bt_l2cap_smp_pairing_request =
*pdu =3D frame->data;
=20
-	print_smp_io_capa(pdu->io_capa);
-	print_smp_oob_data(pdu->oob_data);
-	print_smp_auth_req(pdu->auth_req);
+	print_smp_pairing_features(frame->cid, pdu->io_capa, pdu->oob_data,
+								pdu->auth_req);
=20
 	print_field("Max encryption key size: %d", =
pdu->max_key_size);
 	print_smp_key_dist("Initiator key distribution", =
pdu->init_key_dist);
@@ -2764,9 +2780,8 @@ static void =
smp_pairing_response(const struct l2cap_frame *frame)
 {
 	const struct bt_l2cap_smp_pairing_response *pdu =3D frame->data;
=20
-	print_smp_io_capa(pdu->io_capa);
-	print_smp_oob_data(pdu->oob_data);
-	print_smp_auth_req(pdu->auth_req);
+	print_smp_pairing_features(frame->ci=
d, pdu->io_capa, pdu->oob_data,
+								pdu->auth_req);
=20
 	print_field("Max encryption key size: %d", pdu->max_key_size);
 	print_smp_key_dist("Initiator key distribution", pdu->init_key_dist);
--=20
2.54.0 (Apple Git-157)

