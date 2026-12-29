Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565330;
	b=Nix55MLo61hBfk4AdYrEweYQ4lYpBlM9nuM6SP5+27pu2e5r8WYi9KSxB8YHhhoZqHig
	 x3BK1dZzxHxD6f7M6SPXrQrBIo1MDqkz8rCRRxlJ7PCWtueKAhpYBuBwqnc8EtX7Oxpv0
	 7zf0gnUOmF6tHN5OVf8lxL4EkrS61X1qQMH17VjNiWTz6FWDw9fFam5vUN9azFl1TkGlq
	 m8WO9hNKoWtETCheT3FYO4Jv+yTlajWyJACzIC1of3x8ea3/YdyliPyCr/8nOott7V1pH
	 /uhh42hfDpJ5Occ+DZBrl0k/WZY9pdXnwGKOi2WOSqJrsTuYeJv0RjH+JrD6vk7M8hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565330;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=6744auLLkjyNQL4d22XCtVsGiaguPY1/rWMelrcf/cw=;
	b=W3ZdgQj2TQ29FE02rHY4acACHPOhKXnWk2Gl2pFLxkJlFD+9R1AR0aMA5rcadberIxdJ
	 YEsXF9kDQsj3j6Itrn4Fk7+XQgAF+DD+oiNPIcLPaM7fad2IR7fN33W5R4AOd8VSDy84A
	 268WOPPEalN9xnbndeR/x5MlRbzvXFi3Tb+jgujPpONRjYxSSAnflKrYH6wS3Xr933H5O
	 qR7Z0te4EPK599kx72lZg/qqWDRuVygm/GGrqRLURVj9LJBGADFRFf9MwE9hKXdk7CUx0
	 mmR2L+aoJKyNe/2Ae+RZIksD5WuHnD0cbjqEpZdkPTr3QgFSAqruFLBgq8KH4JWzfXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jarrah.ca;
	spf=pass smtp.mailfrom=rsend.jarrah.ca;
	dkim=pass header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=QKFrIgub;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=StI0kDyu;
	arc=none smtp.remote-ip=54.240.48.185
Received: from a48-185.smtp-out.amazonses.com (a48-185.smtp-out.amazonses.com [54.240.48.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD18606A682
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 17:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD18606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jarrah.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.jarrah.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=QKFrIgub;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=StI0kDyu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=jarrah.ca; t=1798565329;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=tVoQOIejJYO1cPTAUNlJeJgKsfMvbkUXsQ+B+NbAJR0=;
	b=QKFrIgub9WKKCxEjxE12G8b+eyyoRU67aurQbRKyKDl0LT6fM+gIn9UjVhHItSDL
	Xa/EDJoZYu+QS0AakzimI9AMKZqdsQF4C4WgM4AXC46vu9frmoer8HjdYq795Ld86o2
	QHe9gRN6j+0y1I/zYEzM254XiavzoHYfbWDIVp7c=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798565329;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=tVoQOIejJYO1cPTAUNlJeJgKsfMvbkUXsQ+B+NbAJR0=;
	b=StI0kDyu0cwHTSZBC1VN2jS4eixjAm5CgIb2K1GXefX/oJwCAw0BUMk9j5eTE7R8
	odpuK6ROeiE+gu08PdMxiKLWt0XNHXREXG7J4MzKM0/tRuyMA4yd7vFcKcRVUYOUq/j
	8V70JyvFyAqZG2mgWkS+XBKJ+GOleJZgAQCr5T8I=
In-Reply-To: <20261229172843.3998659-1-bluez@jarrah.ca>
References: <20261229172843.3998659-1-bluez@jarrah.ca>
X-Mailer: git-send-email 2.43.0
From: Jarrah Bloomfield <bluez@jarrah.ca>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com, bluez@jarrah.ca
Subject: [PATCH BlueZ v2 1/2] shared/gatt-client: Split characteristic
 discovery by UUID size
Message-ID: <010001a2c2d8f78a-a207a61f-d4f6-49f0-b5cd-6f92b177644b-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2026 17:28:48 +0000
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
Feedback-ID: :1.us-east-1.QlEIz1dpwWdVJProZ9oteN00OC4RP4aREVQL5JIpKhreRJ8aLpWI3Q2r0qCOXrPwnNwrJBdLydH72SKd0bSoxT9BYuiPd1Nho6YZlP1oaq0yp06Uk3q7rhcZRmi2vZb2ZyeMBFd3nW/BaTkl5DaXnpLnsdL9E8ECqiylNK5jy2s=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.48.185

Some devices answer characteristic discovery with a single Read By Type
Response that mixes 7-octet (16-bit UUID) and 21-octet (128-bit UUID)
records under one declared length, against Core Spec Vol 3, Part F,
3.4.4.2. The Roland FP-E50 and GO:KEYS BLE-MIDI keyboards do this, the
list is sliced at the wrong offsets, and the BLE-MIDI I/O characteristic
is never found.

Such a response cannot be parsed reliably, so avoid asking=
 for it. The
FP-E50 only mixes the two when the requested range spans =
services of
both kinds: discovered one service at a time, as Android does, =
all its
responses are well formed.

Split the discovery ranges where the =
size of the service UUID changes,
so that no range spans services whose =
UUID sizes differ. Neighbouring
services of the same size are still =
discovered together, so a device
that only uses one size sees the same =
requests as before.

A single service that has characteristics of both =
sizes is still requested
as one range, as before.

Link: https://github.=
com/bluez/bluez/issues/604
Suggested-by: Luiz Augusto von Dentz <luiz.=
dentz@gmail.com>
Assisted-by: Claude:claude-opus-5-6
---
 src/shared/gatt-client.c | 80 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/src/shared/gatt-client.c =
b/src/shared/gatt-client.c
index 2870d54..b078b07 100644
--- a/src/shared/gatt-client.c
+++ b/src/shared/gatt-client.c
@@ -1241,6 +1241,84 @@ static bool discovery_parse_services(struct =
discovery_op *op, bool primary,
 	return true;
 }
=20
+static bool service_has_uuid16(const struct gatt_db_attribute *attr)
+{
+	bt_uuid_t uuid, uuid128, uuid16;
+
+	if (!gatt_db_attribute_get_service_u=
uid(attr, &uuid))
+		return false;
+
+	/* The UUID is a 16-bit one if =
shortening it does not change it */
+	bt_uuid_to_uuid128(&uuid, &uuid128);
+	bt_uuid16_create(&uuid16, get_be16(&uuid128.value.u128.data[2]));
+
+	return !bt_uuid_cmp(&uuid, &uuid16);
+}
+
+static struct =
gatt_db_attribute *prev_pending_svc(struct discovery_op *op,
+						struct gatt_db_attribute *attr)
+{
+	uint16_t handle =3D =
gatt_db_attribute_get_handle(attr);
+	struct gatt_db_attribute *prev =3D =
NULL;
+	const struct queue_entry *entry;
+
+	/* Secondary services are =
queued last, so this is not in handle order */
+	for (entry =3D =
queue_get_entries(op->pending_svcs); entry;
+							entry =3D entry->next) =
{
+		struct gatt_db_attribute *svc =3D entry->data;
+		uint16_t start =3D gatt_db_attribute_get_handle(svc);
+
+		if (start < handle && (!prev ||
+				start > gatt_db_attribute_get_handl=
e(prev)))
+			prev =3D svc;
+	}
+
+	return prev;
+}
+
+/*
+ * The records of a Read By Type Response all have the same length, so a =
server
+ * has to end the response where the size of the characteristic =
UUIDs changes.
+ * Some devices (e.g. the Roland FP-E50 and GO:KEYS =
BLE-MIDI keyboards) do not,
+ * and mix both sizes in one response, which =
cannot be parsed reliably.
+ *
+ * Characteristics normally use the same =
UUID size as their service, so never
+ * let a range span services whose =
UUID sizes differ. Neighbouring services of
+ * the same size are still =
discovered together.
+ */
+static void split_discov_ranges(struct =
discovery_op *op)
+{
+	const struct queue_entry *entry;
+
+	for (entry =3D queue_get_entries(op->pending_svcs); entry;
+							entry =3D entry->next) {
+		struct gatt_db_attribute *attr =3D =
entry->data;
+		struct gatt_db_attribute *prev =3D prev_pending_svc(op, =
attr);
+		struct handle_range match_range, *range, *new_range;
+		uint16_t start;
+
+		if (!prev || service_has_uuid16(prev) =3D=3D
+						service_has_uuid16(attr))
+			continue;
+
+		start =3D =
gatt_db_attribute_get_handle(attr);
+		match_range.start =3D start;
+		match_range.end =3D start;
+
+		range =3D queue_find(op->discov_ranges, =
match_handle_range,
+								&match_range);
+		if (!range || range->start =
=3D=3D start)
+			continue;
+
+		new_range =3D range_new(start, =
range->end);
+		if (!new_range)
+			continue;
+
+		queue_push_after(op->dis=
cov_ranges, range, new_range);
+		range->end =3D start - 1;
+	}
+}
+
 static void discover_secondary_cb(bool success, uint8_t att_ecode,
 						struct bt_gatt_result *result,
 						void *user_data)
@@ -1289,6 +1367,8 @@ next:
 	if (op->svc_last < 0xffff)
 		remove_discov_range(op, op->svc_last + 1, 0xffff);
=20
+	split_discov_ranges(op);
+
 	range =3D queue_peek_head(op->discov_ranges)=
;
=20
 	if (range)
--=20
2.43.0

