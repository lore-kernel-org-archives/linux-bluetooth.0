Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508660;
	b=PZP182467a37nM+S+4PMYuvKANfN0nAnF95d+20o5LWYmhXJ3XoRAFTJ7TUFocxWCV8k
	 hgxsrQowOxRfeWyv5s+St7U7R4WvjdIARgNmLcSfaBD8g7nm0Uzb/gBCPRXGmjcqI3FXi
	 jKbkkxhmyC9nIjOhjnAaGSg0n6fv1enfhkHnWk7SoamlX8Hvj1PrWXLglehBvNirn0W1C
	 dqX1VJfMkyBEYhbjbscY2Z3F5mVjJv2sYP3fBq+Wn2jYtO32MfRTjEpU3KU4+V+04KOnJ
	 SeHlnXd797szlau/iDSCex1GEYi6Smr4nSvhOSR+528owGTi8P0oVK6FWFUcBNlB0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508660;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=9BPimKaOwESrtbTYK/vvcbYkcD+fWYVcMhu2vfSZ3Ps=;
	b=ZDbCrYTutgAMPL1YTfMeQyIOS/jhmPyWvb0uacwgC+yhzcgBIUNISsDEXpCfCY8KlLsv
	 Zne8Cfjvo/mDabQWcyqzRVhKvbdhycTC50Tcw+IFXPqH/IKQc6WOIDQkp5R0hW5rg8F1A
	 TFNeJwqZRv2BtSgpOZ6nfbdc9TSmzbZecNuAdl3HsBOYPaRqz1Z58K6v2S8Y9MCLoXOBY
	 j5v9hWOzUDnzjURbqUwY+QKazIMe3VpeWts5Gc668jXBDnygod9qPZOuHZWvcsDmmL2hq
	 DUoE5YwdxjWyOrluLyBDoCr1qCFYnzmJEiHUaflIPL83vL4K6hXwMaqwv71f4cuykuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jarrah.ca;
	spf=pass smtp.mailfrom=rsend.jarrah.ca;
	dkim=pass header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=WWO5SdUG;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=IrgKN8+x;
	arc=none smtp.remote-ip=54.240.48.65
Received: from a48-65.smtp-out.amazonses.com (a48-65.smtp-out.amazonses.com [54.240.48.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CCF606A330
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 01:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CCF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jarrah.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.jarrah.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=WWO5SdUG;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=IrgKN8+x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=jarrah.ca; t=1798508659;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=hZ5nq33WEUHTskWJreSqLJ3OpUqj5bK7vAhIEu3MK6w=;
	b=WWO5SdUG5eRHc/Anmc5We29CBJjqfVzF7G24h0USHWVp6rwc+k08skc+lsCAVOgp
	gOHYqfOFy/8tGtAjEfcxqxv7zotgyMoHpcMS3SZduGYV0aanhHB+4tqYcMMJ7nmDpqN
	d94ykl4yJIALzEjLjgUvRvsK0+W5GqtJ9V/MAghY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798508659;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=hZ5nq33WEUHTskWJreSqLJ3OpUqj5bK7vAhIEu3MK6w=;
	b=IrgKN8+xp5TRtyoDuG3tLfeIF/sLQebm44sESTRv5jKfNC7pmncDNhUCeaBVjyNN
	SAvLljajLuj56/+aqjrwUvbetGsgAWOm1K/5I8AMRBIW0o9wu5COCaw0diPkRFkeu/H
	cSNUlawv9QKbqhEPnifr/iPLc/zUZ5goCUA4hFeg=
In-Reply-To: <20261229014256.2668139-1-bluez@jarrah.ca>
References: <20261229014256.2668139-1-bluez@jarrah.ca>
X-Mailer: git-send-email 2.43.0
From: Jarrah Bloomfield <bluez@jarrah.ca>
To: linux-bluetooth@vger.kernel.org
Cc: Jarrah Bloomfield <bluez@jarrah.ca>
Subject: [PATCH BlueZ 1/3] shared/gatt-helpers: Handle mixed-length
 characteristic records
Message-ID: <010001a2bf7842b5-9a9f6a37-e143-426f-819c-ffd9501332bd-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2026 01:44:19 +0000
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
X-SES-Outgoing: 2026.12.29-54.240.48.65

Some devices answer characteristic discovery with a single Read By Type
Response that mixes 7-octet (16-bit UUID) and 21-octet (128-bit UUID)
records under one declared length, against Core Spec Vol 3, Part F,
3.4.4.2. The Roland FP-E50 and GO:KEYS BLE-MIDI keyboards do this.

When the payload still divides by the declared length the list is
sliced every 7 octets: each 128-bit record is cut into bogus 16-bit
ones, the BLE-MIDI I/O characteristic is never found and the next
request starts from a handle read out of the middle of a UUID.

A characteristic value attribute always follows its declaration
(Vol 3, Part G, 3.3.2), so in a well-formed record the value handle is
the declaration handle + 1, and declaration handles increase. Check the
list against that. If it fails, walk it record by record and append
each record as its own result chunk, which the iterator already handles.
If the list cannot be split either, keep the previous behaviour, so
devices that work today are not affected.

Link: https://github.=
com/bluez/bluez/issues/604
Assisted-by: Claude:claude-opus-5-5
---
 src/shared/gatt-helpers.c | 130 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 128 insertions(+), 2 deletions(-)

diff --git a/src/shared/gatt-helpers.c b/src/shared/gatt-helpers.c
index 6d307e8..e4bc882 100644
--- a/src/shared/gatt-helpers.c
+++ b/src/shared/gatt-helpers.c
@@ -1278,6 +1278,116 @@ struct =
bt_gatt_request *bt_gatt_discover_included_services(struct bt_att *att,
 	return bt_gatt_request_ref(op);
 }
=20
+/*
+ * A Read By Type Response to=
 characteristic discovery must hold records of
+ * one length, 7 octets for=
 a 16-bit UUID or 21 for a 128-bit one (Core Spec,
+ * Vol 3, Part F, 3.4.4=
.2). Some devices (e.g. the Roland BLE-MIDI keyboards
+ * FP-E50 and GO:KEYS) mix both lengths in one response. When the total =
still
+ * divides by the declared length, the list is silently sliced at =
the wrong
+ * offsets and the 128-bit characteristics come out as bogus =
16-bit ones.
+ *
+ * A characteristic value attribute always immediately =
follows its
+ * declaration (Vol 3, Part G, 3.3.2), so in every well-formed=
 record the
+ * value handle is the declaration handle + 1 and declaration =
handles
+ * increase. chrc_list_uniform() checks a response against that; =
when it
+ * fails, chrc_list_split() tries to walk the list record by =
record and
+ * appends each record as its own chunk, which the iterator =
already handles.
+ */
+static bool chrc_record_ok(const uint8_t *buf, =
size_t len, size_t off,
+						size_t rec_len, uint16_t prev)
+{
+	uint16_t handle, value_handle;
+
+	if (off + rec_len > len)
+		return false;
+
+	handle =3D get_le16(buf + off);
+	value_handle =3D get_le16(buf + off + 3);
+
+	return handle > prev && =
value_handle =3D=3D handle + 1;
+}
+
+static bool chrc_list_uniform(const =
uint8_t *buf, size_t len,
+							size_t data_length)
+{
+	uint16_t prev =3D 0;
+	size_t off;
+
+	if (!len || len % data_length)
+		return false;
+
+	for (off =3D 0; off < len; off +=3D data_length) {
+		if (!chrc_record_ok(buf, len, off, data_length, prev))
+			return false;
+
+		prev =3D get_le16(buf + off);
+	}
+
+	return true;
+}
+
+static size_t chrc_next_len(const uint8_t *buf, size_t len, size_t off,
+								uint16_t prev)
+{
+	static const size_t lens[] =3D { 7, 21 };
+	unsigned int i;
+
+	for (i =3D 0; i < 2; i++) {
+		size_t end =3D off + =
lens[i];
+		uint16_t handle;
+
+		if (!chrc_record_ok(buf, len, off, =
lens[i], prev))
+			continue;
+
+		/* The rest must be empty or start with =
a valid record too */
+		if (end =3D=3D len)
+			return lens[i];
+
+		handle =3D get_le16(buf + off);
+		if (chrc_record_ok(buf, len, end, 7, =
handle))
+			return lens[i];
+	}
+
+	return 0;
+}
+
+static bool chrc_list_split(uint8_t opcode, const uint8_t *buf, size_t len=
,
+				struct bt_gatt_request *op,
+				uint16_t *last_handle)
+{
+	uint16_t prev =3D 0;
+	size_t off =3D 0;
+
+	/* Check the whole list =
before appending anything */
+	while (off < len) {
+		size_t rec_len =3D =
chrc_next_len(buf, len, off, prev);
+
+		if (!rec_len)
+			return false;
+
+		prev =3D get_le16(buf + off);
+		off +=3D rec_len;
+	}
+
+	prev =3D 0;
+	off =3D 0;
+
+	while (off < len) {
+		size_t rec_len =3D =
chrc_next_len(buf, len, off, prev);
+
+		if (!result_append(opcode, buf + =
off, rec_len,
+								rec_len, op))
+			return false;
+
+		prev =3D get_le16(buf + off);
+		off +=3D rec_len;
+	}
+
+	*last_handle =3D prev;
+
+	return true;
+}
+
 static void =
discover_chrcs_cb(uint8_t opcode, const void *pdu,
 					uint16_t length, =
void *user_data)
 {
@@ -1312,8 +1422,22 @@ static void =
discover_chrcs_cb(uint8_t opcode, const void *pdu,
 		goto done;
 	}
=20
-	if ((data_length !=3D 7 && data_length !=3D 21) ||
-					(iov.iov_len % data_length)) {
+	if (data_length !=3D 7 && =
data_length !=3D 21) {
+		success =3D false;
+		goto done;
+	}
+
+	/*
+	 * A list that is not well formed at the declared length may hold
+	 * records of mixed length; if it splits cleanly, take it that way.
+	 * Otherwise keep the previous behaviour.
+	 */
+	if (!=
chrc_list_uniform(iov.iov_base, iov.iov_len, data_length) &&
+			chrc_list_split(opcode, iov.iov_base, iov.iov_len, op,
+							&last_handle))
+		goto next;
+
+	if (iov.iov_len % data_length) {
 		success =3D false;
 		goto done;
 	}
@@ -1328,6 +1452,8 @@ static void =
discover_chrcs_cb(uint8_t opcode, const void *pdu,
 		goto done;
 	}
=20
+next:
+
 	/*
 	 * If last handle is lower from previous start handle then =
it is smth
 	 * wrong. Let's stop search, otherwise we might enter infinite=
 loop.
--=20
2.43.0

