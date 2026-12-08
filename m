Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.85.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691831;
	b=WsV7pJY/f1ia5ceB3ljaMW5Vlut2UVYtAZCK5atIyjER/UPaLPWSDaC6oAINUGW0VtNW
	 81OYMNneFz9mxGfQfAZg1Dvu93gp+/KGxjGI5gCy5egXrxdmBa5kWelj5q1wPM3E7ZrP+
	 dkqZjNdRtmAuhJw8XRPzS0RXroDdrulKqvGi6xgyrL2PKRqf0B5bfmyA7U8/oCKH3gEyI
	 rtgzslPVMCuRSOgqPhaNqkHWepWs9YTeACx7J+qspj1hjqTJVTlXzkQTzJdGJN0rh9riS
	 g2kyZrjZ3EJKnQHxo3FgPNgQyeErZXFFWR8sUQnI+kIneQUfBLedNws6YG5hpaj1n4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691831;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-JNJ;
	bh=l0vBzbItexz1nCGFnAmY2WFYBi9+/d3/YmPlW6Q1rZc=;
	b=VfbtBuRFFZndihEaa0/qeuLaqubiKfbdtFMK0iCL+foy9CHDjWKsx3S1FjHe+DjSADP7
	 D92av2DAliXRBWWMd5XTJih/V1XRLRRYXG0oayvd6b4b7HiydlyNfNEMm7onV78J1x39y
	 rzNjfk9NNZpM4TcTz5QSiWMAVuSc6reqXofZkR49LFhoHitYapPd/BfQ0Rzfcbz11FjvW
	 GRImh0C/qeYMZ6UbznpIx423gZW+GOGcRcw6CMu0XVG/V4imGZyKF8Q4lAMmpAJPtf0WP
	 HmYs4ydQrcp6FjPZD7Hy5IUrVakwM2paxlcUD5SdhVRuZGSxFW8Fu/3FIeTKZ6yvh/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tawheed.cc;
	spf=pass smtp.mailfrom=tawheed.cc;
	dkim=pass header.d=tawheed.cc header.i=@tawheed.cc header.a=rsa-sha256 header.s=sig1 header.b=XQENO2V8;
	arc=none smtp.remote-ip=57.103.85.233
Received: from outbound.qs.icloud.com (qs-2006k-snip4-2.eps.apple.com [57.103.85.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB959606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 01:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB959606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tawheed.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tawheed.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tawheed.cc header.i=@tawheed.cc header.a=rsa-sha256 header.s=sig1 header.b=XQENO2V8
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-5 (Postfix) with ESMTPS id 89C5030004F4
	for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 01:03:47 +0000 (UTC)
X-ICL-RepId: 01a2532d-9ac5-7a53-8733-f184868a2f22
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tawheed.cc; s=sig1; t=1796691829; x=1828227829; bh=l0vBzbItexz1nCGFnAmY2WFYBi9+/d3/YmPlW6Q1rZc=; h=Message-ID:Date:MIME-Version:From:Subject:To:Content-Type:x-icloud-hme; b=XQENO2V819wlD7BQryecGDKXZ+d/Up4UcO/KK7+NF+65TFw7y6MSMJ6bjCqjvM2M+7m5NpFbID5xtpIO7+eh+UDu+XV2IHtPyKA6EPTUApSRsrBL5BJzhMQKeIdzBN/B9Iqvy9ZCOclJBZvHZEhYPrudCXcdjQ9Zmd6Aw6Gep+QWe50oIEFZubkLxM8pR8q+nTghx3NevjJ8UyN/mUeEfdNyD+IGFIcfjzDakxv34+/BRbYo/p10MAm18/+rekHV0ovUykg4y5cVlM+H6w+/coMHbnHwS0jJKt3XBHG8bnEGBQFVXcRalzBVrclUdoOIQT6wOQ/6wkv3ColSVk9f5w==
mail-alias-created-date: 1711150425226
Received: from [10.0.0.97] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-5 (Postfix) with ESMTPSA id 69D0E300025E
	for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 01:03:46 +0000 (UTC)
Message-ID: <672c588b-b106-4b9f-894f-a245240da660@tawheed.cc>
Date: Mon, 7 Dec 2026 20:03:45 -0500
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Tawheed Makhdoomi <_@tawheed.cc>
Subject: [PATCH BlueZ] gatt-database: Restore app CCCs on reconnect
To: linux-bluetooth@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwNCBTYWx0ZWRfX4Neia9bLMGj3
 Ha8Ln+BhMb24m3LSqBNUCGQUltKeW+k7+1KflqbvPjQ/9TrO1UTVATMoR7n7X7pdewoQuYjALfy
 8Y5+gWFrgNZLEpdyaCENxMqSAoJGBBo=
X-Proofpoint-ORIG-GUID: J-RNHQMzq9-M0EYm39otGDxs2vt2pItg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwNCBTYWx0ZWRfX6JfPJDV7c4vW
 hdkZMrapXhd+iR0pj97PEiFVUM8uxXsSlqdHDL0qGWodmTKHR6CbQOz3n0dvCnfZ/l76rwuqZuq
 XCnaUnpA77hDRNHLf8bbIGdoDvin2+U1T856B7T+gCQbrCH8dcYzJyNs+OYiMVAZylHcv/xNaRR
 emq0of0JKp169pSsKR4rfLtZg/34qdD0NHqhIzgZz/2PWqNS63sxqRu1mUJpWAKvovCe2qlmAWD
 ddX5Q5qaXrbLd4QaehrkDOGetuFrYk9DytZki2k03+Au+ej4/x/g0UQQ83WBc4frJep5U7QJhS9
 0DjPTN1ZlyMXlvHJnqZfwc72H7u3+ZcnqJo402/xOT6RvKqYYEjvVAcjlbQhmA=
X-Authority-Info-Out: v=2.4 cv=L92I0OT8 c=1 sm=1 tr=0 ts=6b175773
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=MUMyTuqJ5fOr1Nv7BSmb:22 a=s4QWKuXCb4Hc8WuBfKYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: J-RNHQMzq9-M0EYm39otGDxs2vt2pItg
X-JNJ: AAAAAAABOZQF0FIiOO1QXLPKRPOLHIomAMsvFgPbkv1bBuLhFf3zu62/7Otn/dXzowREjd
 XxAXNT/yPLi3y+j8mKVoBE8GBOlHnV83lE+6HGmz+pfGfhqe5Rh/lV9YjnDgrxWTKChdhK
 0DvRhkbCNHCgjkByqvJnV9EKwDaVF2zMIFdbxe9F4QaNliSH9fem5xi3qv9iYEzkVuk6Jw
 XM6LbK0XyaIHiWSOV4ubhR/BcQ0RKtdQOQpbtu68JH7axoJTcroCK8mdtDN9m5yR5FQq8x
 jCuNFniBG7D+S1Hv4/d2n4mU04/g9SzQ6IinBXkVzBT6HGemtYr4pcR17JvCr793I4dyaz
 SK3ENqDUR7z3sar3Ka4T7k2MJVdfTD41uH5SdYUrU2kAFPrr01+kfZQCuqgvYkOLzZEZbT
 ruppXu4Wt7sl6LLGRy5R+rYSLM2dMDshFkd/lBLi6H+VNkqelBhBPbZVFBAlD5p/kJ3eFu
 cApu6b2jrMqrSKCHIaWYT4ta9spul8HOwDQxibMPzS9YaHya9g5SsyDG/m/W1qnAcQddC3
 /w43piDZyP5vVu1zce2proTY9tFT1VEZ8xIqv1mUZw4a28mFQyqmeLSk3IqIW6ywkNVUY2
 ul/AUcMhLQuIWUnQmp+wBgwZuSzroiZ0zsg8El55EF41+d1YluwocoERLNsncS0qQF6v7J
 xfXkxKhC1V01EomnTJCG/kCWcXvvWjZmlGerGT4vm2PBIesTIASnbxHlkGL0udDDWbtrsG
 wvhcB4t5V2jgXHHY0HBHYWSgZzNukcoevBLf86QEWaH6WN9k+Iln13MO5K7hlJMvj+j9hL
 6GfMdMCBs2VIcpZC0grKqeT0lR9J3w5oyeXjbyKcDNLk3GeRqKHNWL328qknEye5hhi1PP
 X5kr5u7U/Jqhd9jYN0qzzfl74RI3VbS45VI8V49Lst4Ij6cYvBSOy6ZFfyoOneUqdHGuqg
 N3lIEDMfSJ5u1ibH8FHo3m8B4x41yU6nqv3EEFjEvr0ALAViMYMGBC2+XsHaJW5RPJ4CaJ
 8fprS9k8fNscPK8jTzUwVAQjMFknjpBbtxsIUtXsitblrmRbo8F6D5abs2OhjCC4/MkOtJ
 sMttcIXvYnrJptv+x1mR77OFHSJ2YoCKoF44FwJLQxzuHVcsj5dU8wAwwNVF6MztGESmt2
 Zt1pdaPdaa2H2H0N4eRJekdwL1A4BLVnlstcD2OxtKP42RN5/R03RImT3o9cZ2

The CCC state of a bonded device is kept across connections, but the
notification IO an application hands over with AcquireNotify is tied
to the ATT bearer and closed on disconnect. A bonded client does not
have to write its CCCs again (Core spec, Vol 3, Part G, 3.3.3.3), and
writing an unchanged value does not reach ccc_write_cb(), so the
application is never asked for a new IO and its notifications to that
client stop. macOS behaves like this when it reconnects to a HID over
GATT peripheral implemented with GattManager1: input reports stop
until the pairing is removed.

When a bonded device connects, replay its stored CCC values for
characteristics that use AcquireNotify, and stop counting the closed
IO, so the application acquires one for the new bearer.

Fixes: 88dfe179a568 ("gatt: Implement AcquireNotify for server")
Assisted-by: Claude:claude-opus-5-5
---
Tested with an application that implements HID over GATT (keyboard
and mouse) through GattManager1 and AcquireNotify, and macOS 27: after
a link loss the Mac reconnects and input reports arrive again within
about a second, without writing its CCCs.

Not done: I have not written a unit or functional test for this.
Also not covered: CCC values of application characteristics are not
stored, so after bluetoothd restarts the client still has to
rediscover the services.

 src/gatt-database.c | 69 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 68 insertions(+), 1 deletion(-)

diff --git a/src/gatt-database.c b/src/gatt-database.c
index cbee49d..4b004a8 100644
--- a/src/gatt-database.c
+++ b/src/gatt-database.c
@@ -4225,6 +4225,57 @@ struct gatt_db *btd_gatt_database_get_db(struct btd_gatt_database *database)
 	return database->db;
 }
 
+struct ccc_restore_data {
+	struct btd_gatt_database *database;
+	struct bt_att *att;
+};
+
+static void restore_external_ccc(void *data, void *user_data)
+{
+	struct ccc_state *ccc = data;
+	struct ccc_restore_data *restore = user_data;
+	struct ccc_cb_data *ccc_cb;
+	struct external_chrc *chrc;
+	struct gatt_db_attribute *attrib;
+	struct pending_op *op;
+	DBusMessageIter iter;
+
+	if (!ccc->value)
+		return;
+
+	ccc_cb = queue_find(restore->database->ccc_callbacks,
+				ccc_cb_match_handle, UINT_TO_PTR(ccc->handle));
+	if (!ccc_cb || ccc_cb->callback != ccc_write_cb)
+		return;
+
+	/*
+	 * Notifications through StartNotify go to every device with the CCC
+	 * set and keep working, but the IO from AcquireNotify belonged to the
+	 * previous ATT bearer and was closed with it.
+	 */
+	chrc = ccc_cb->user_data;
+	if (!g_dbus_proxy_get_property(chrc->proxy, "NotifyAcquired", &iter))
+		return;
+
+	/* The closed IO was still counted, ccc_write_cb() counts the new one */
+	if (chrc->ntfy_cnt)
+		__sync_sub_and_fetch(&chrc->ntfy_cnt, 1);
+
+	attrib = gatt_db_get_attribute(restore->database->db, ccc->handle);
+	if (!attrib)
+		return;
+
+	op = pending_ccc_new(restore->att, attrib, ccc->value,
+					bt_att_get_link_type(restore->att));
+	if (!op)
+		return;
+
+	DBG("Restoring CCC 0x%04x value 0x%04x", ccc->handle, ccc->value);
+
+	if (ccc_cb->callback(op, ccc_cb->user_data))
+		pending_op_free(op);
+}
+
 void btd_gatt_database_server_connected(struct btd_gatt_database *database,
 						struct bt_gatt_server *server)
 {
@@ -4239,7 +4290,23 @@ void btd_gatt_database_server_connected(struct btd_gatt_database *database,
 	bt_gatt_server_set_authorize(server, server_authorize, database);
 
 	state = find_device_state(database, &bdaddr, bdaddr_type);
-	if (!state || !state->pending)
+	if (!state)
+		return;
+
+	/*
+	 * A bonded client expects its CCC configuration to persist across
+	 * connections (Core spec, Vol 3, Part G, 3.3.3.3) and does not write
+	 * the same value again, so let applications acquire the notification
+	 * IO for this new bearer.
+	 */
+	if (state->ccc_states) {
+		struct ccc_restore_data restore = { database, att };
+
+		queue_foreach(state->ccc_states, restore_external_ccc,
+								&restore);
+	}
+
+	if (!state->pending)
 		return;
 
 	send_notification_to_device(state, state->pending);
-- 
2.53.0

