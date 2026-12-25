Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.86.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222079;
	b=Yfq+TF/RBpltlZdtozxCTeYDCqvc4Hr5wErQrHCxl7cN4jIkJb6ptqm8fxx5pYSK3mXx
	 6ukQUz1mzsWJXbytVzpsXuVxWwV9HGexEFXEVbwYgf601QCltg6/fGTr/RaUqBtr5Q2Vy
	 WH+ExDCnEFZkOL656fLs/m537wypFNM1XNuNPH1Ww/UJLHqafDvjZvPWvZ7qzxCnzJXi7
	 261MmUvYZpvPTwX82xIYnEb218daGfqJN+/RNB4BMgyRgTvmiWqIHnsj5o5hqfnpcwKqd
	 v4iyf5fR3qIy3V9HrrSVgUOpescC9wEhjqTMuI70Wr+siPvbSg7qplK27Q4DNnG7cqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222079;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=QAof66IxQeSgxPwsv0kR8wuxtg1Eh3nkCf+grgEn6Yw=;
	b=BMkSwUX9fVEEcEi5zY1XPtbVIIUwp/nEwX7HMNXg+FmefVXk6l6ggy1hM7cGn3qVwUqJ
	 kDazmlNxC66Jz4oW04qeZq0v5wUz79KvWYpn9hIqJ3uRs9eSfYtp6PJNasl34kgLmho/K
	 xbj7CT0GfuCSsnAGt73BJwGYquj4RDD3pVn1HMMvGV54XePg02hp2jUNRzjhvwSsn4J6Y
	 gmzr/TjIxE2k8qq2ns8wZLI1NaIcZ9Ixk0I8TOOA1ONsAlLAH3l2W9n91gNmbq+E2iku0
	 8Bg5FyZPucWwiFx9GRVconzlw8x5ngVToTjFcovCrYT48yalVxaLzVGbin0RYIdFRUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tawheed.cc;
	spf=pass smtp.mailfrom=tawheed.cc;
	dkim=pass header.d=tawheed.cc header.i=@tawheed.cc header.a=rsa-sha256 header.s=sig1 header.b="UnKjQ/De";
	arc=none smtp.remote-ip=57.103.86.115
Received: from outbound.qs.icloud.com (qs-2003l-snip4-2.eps.apple.com [57.103.86.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70996606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 18:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70996606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tawheed.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tawheed.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tawheed.cc header.i=@tawheed.cc header.a=rsa-sha256 header.s=sig1 header.b=UnKjQ/De
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-6 (Postfix) with ESMTPS id 8BCF430002C9
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 18:07:56 +0000 (UTC)
X-ICL-RepId: 01a2ae63-5a2b-7422-87be-3819d2342547
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tawheed.cc; s=sig1; t=1798222077; x=1829758077; bh=QAof66IxQeSgxPwsv0kR8wuxtg1Eh3nkCf+grgEn6Yw=; h=Message-ID:Date:MIME-Version:From:Subject:To:Content-Type:x-icloud-hme; b=UnKjQ/DeTHiAchTd4JZYRrZnLghxnipm1K0Y9d0G07S7ep75Rh9i5yAaGeCCB0rucvpkF3Vd6dzGrF93ulD3LGH78I44C93v/a8NhqxW6K0Cdjuq/kyIYI/5zGMLFLvvIsFSnTV7b3lDX50qYdaq8YplWHtlXv9FVEQkj5/HQcGXO9ak+iAMiTnEekki2I6AQnqG0pjFFTjMnSKRu/xCgRreWjmyXwtJ7TRNO2WpIf3VPj2WgDvDBQtUeF5ctPH3NGS5Gk+IFOmTxIJr6GvKNNsAylZmbcvYbZ6S6jsvSXSkJ2iaMlzXO04ZRnEahdCzo8yLuw3il/ZQr1eug7t3zg==
mail-alias-created-date: 1711150425226
Received: from [10.0.0.97] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-6 (Postfix) with ESMTPSA id C7D803000236
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 18:07:55 +0000 (UTC)
Message-ID: <b5af70bb-4bed-4d31-b047-f348d99642ca@tawheed.cc>
Date: Fri, 25 Dec 2026 13:07:54 -0500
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
Subject: [PATCH BlueZ v2 1/2] gatt-database: Restore app CCCs on reconnect
To: linux-bluetooth@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX2Z6PyysOM5is
 IlURTVeB3PHPQeEB45Jp4Q6nfBSNAEuZrEO9B+HlSp9tTI8/qM8Ef8gGt1+8f+ogF2qwjkjTNpT
 4wCEWdosISocXR+dMhMIY8BPzBmgYmw=
X-Authority-Info-Out: v=2.4 cv=Vs62kO2n c=1 sm=1 tr=0 ts=6b2eb0fc
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=66zDSPFCUvy2ELiaIz_N:22 a=VwQbUJbxAAAA:8
 a=s4QWKuXCb4Hc8WuBfKYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: jtS2QT_ogjFBfxQB7kRteahalynioqHV
X-Proofpoint-GUID: jtS2QT_ogjFBfxQB7kRteahalynioqHV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfXzUB9QA7deg6N
 GdvOZirAKeWAsVe+8aSDd2ME848SQLgS0rG4K6KLGf9viOlw+2olDYELD0KITdNm1XK+zbXSHek
 vJXq3s6Fc45vCguU8AretShRm1oWNLJb4fOuI594InmCP96FYjv12lTUVbYU2VLbwbhsbZ+EIKC
 y9tDnw8JICVSdJIr4UXd4bxKQ713bNFOZwmgfTlzApSjchTfH84FDgh0Y7SHLNnGhx2DDFhFzqq
 rujEAJxraulKFlnYV48vJ0/LMLUE43wz5aDa+7V4UFc9uqiZuvc9mKmav/sOzPtX/+Wxxx66O7y
 +IHWE1gOjD/4v/uOz63baNXvYTS/vGM7+LFgrrGxVGKTUVq8oYTznMoAF5Ncn4=
X-JNJ: AAAAAAABlfdXTz2HfRx7nC/u2af9Fn792gFrKntliV8zi1U1A8lGL4kwHpGmX/QSZJ3e7g
 nQIryzMCuRok8Q0a4YJs3YoOYGSq0V69O+7BqSB2qcBwFskMxS9cVc8rJuG5W8Q7JpFfOl
 X/tc4/wyHOvBGL7CUY8sMX0LScyyfIJjAb2OTRnovRYPzc/FUq09pkg6jYY4qRJKmFfD1w
 L/naIw9oal+pLYxqEEc1N2AX15jiZGEj+4ZAKsM2eJNoROr8Kdf+vjj757h5Q0WgsNLjD6
 tHaXMPuPos5j/52oEFrrySkTmLmXs5/Fiy6GjRmRGdJxbgPh+mquZk4kCEBdtoNPvZpunA
 Y954m71HMlYquk8KmdTiNXKAJsK4G0PdNAAGiJOubCnubSk2xlXLWNSLYHFXwsBwQdRe3Q
 zvKRggpMvhqYiBVug1A6mW9TZOYirhqZ9HCHiR2eFlR8RJ+5xr0csLIsEY23W/+VlZ0PUv
 wMOqsMSsvEQThs9cuAV+UAjzLIiIxkBjtktIfNCpR9zBKl2IO46tI+wQEUcU3swKwAXuv/
 4t3IfGHlKO6eTkgBwc+Uf553BpsygMbDU+AWH3AJk9uD0wxCYZIRdko4PPuz7i+/nuPCij
 LcqvduFd5boBPtsxSXCQVI8NPp7p6MIPgHn50NdNotRhcaYyf/YLFzIQfVQcBWZ0gNa2Kf
 cpjiJoN+hYgdiRrORdSNedVfRBvoxREGnUklifY/XfAYnYrvW1DTBY/oRSE+9V147sIDXd
 CX32e+8vDVObpq3jPvkCw7BRnKVwE7PJUUtNdffcXkBQAR5WCDSNrU4SWKhCQ95gSltBCu
 BAXDSg6IoV+aF0XxqfBk9SN2+/UtSS28pVDX9vBTHrz4MdVy/oHlPNYg8Cj0i+LwVHuE10
 MwSSpdJP39FSfdqik/wlnYj1r7MuUCoohsjoNKihy3yDgLFB6foidxooLg6/lf4Zn59Lr5
 rjv4BplA0wThJWzAOEZNmhzwdq/BIJCkfFn2UCkijO+CxHCAj2cU0dW6ZJiAMhsCGrPIB9
 S+YHPRvwIlTo/n4oRTgMTx51MzkH9RDhFXj8r5VJ/9Yz6uagwfFBV9YTKmwuKTrOGauQJm
 Yz/zVJweCev+i/ZrC23CvblWN4hMKRY66pXzBkzYVmnCA9pZTqdVsp0luA67E4lqklgWmY
 cMq3wRRJjDA6UnKJca4fuTJ+gie8vbIBMEepoNc3QmlJVbecuPzFoaF11c3Z1w4SzFEHXG
 Taz2dW0BZ5M8UNwOspzAUT0Sj/in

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
v2: resent, as v1 was closed by the CI without review. Rebased, no
    functional change, and added a functional test (patch 2).
v1: https://lore.kernel.org/linux-bluetooth/672c588b-b106-4b9f-894f-a245240da660@tawheed.cc/

Tested on master with test_hog_restart, as extended in patch 2: both
variants fail without this patch and pass with it. The other HoG tests
and the unit tests pass as well.

v1 was also tested on 5.85 with an application that implements HID over
GATT (keyboard and mouse) through GattManager1 and AcquireNotify, and
macOS 27: after a link loss the Mac reconnects and input reports arrive
again within about a second, without writing its CCCs. That test was not
repeated on master.

Not covered: CCC values of application characteristics are not stored,
so after bluetoothd restarts on the peripheral the client still has to
rediscover the services.

 src/gatt-database.c | 69 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 68 insertions(+), 1 deletion(-)

diff --git a/src/gatt-database.c b/src/gatt-database.c
index d829be45b..4dc3566fa 100644
--- a/src/gatt-database.c
+++ b/src/gatt-database.c
@@ -4247,6 +4247,57 @@ struct gatt_db *btd_gatt_database_get_db(struct btd_gatt_database *database)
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
@@ -4261,7 +4312,23 @@ void btd_gatt_database_server_connected(struct btd_gatt_database *database,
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
