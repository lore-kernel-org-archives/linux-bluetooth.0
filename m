Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798271743;
	b=h98tnGaPaENgW8xXTMtBqI+w2b4cKJRbF+clhwuueWdYDzRIPvHRBnU8iiD6qyHwpUJ5
	 /njX3jwg6HlR7yn3BvFJwfIb1O25nyMwttlrEfvp/dwYTx+m2g2rqgY78hrQaKzkE6zBC
	 lC53vdCYIsKoJNq8NTgrrDFItvi1zwt0PGB0zRRDKEY3t3Y85sGS03WhPrKJcvjwH48PG
	 XS0FK1Es/g2+FeRJX1J64PJqBiJR96NOjqftbCM/bb9YMi6SsSl4Z6PaK5D9pV6kyH0rY
	 wquTIAUcHwuY1bHVdOK+HIB+lSxIQUT5ziK29p/0jjTAPfD5d9lh6oku8OqK1pPNxZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=0t7u4+0BcZsNPhd/FfbyAnmGmaub9TGHbPXxSJJqDKY=;
	b=339fZc3kWaZdtD/tJwCU55lpKz842nLK+oklK7BUVJdhyipP+VaRo8MXIssqeX/sQZy1
	 38V1UPCl3YCC+FAcYmlfMUYmJ+oGJiLIsWw7KSn4Pbap2Qnzg2Ve7snQ1uebCr/6N38Rc
	 Kw7TrEmBdCb9hOTM7fytGss4ahEL7Ul5pyPjNZaUAKgUp1Ku8ySb4rl+4TS9YFI+ZntBt
	 /GHq7P97Y1HGLmF0yk5xmr2t5+7MkPSwhIpgRm8Fa+AKTFIGNuD+K0BNbzchXR8FX9SL8
	 tIdG9DlyDO20lFTG0TlxQWnM50Blojb1ZI+2R9itpLWoNwcWLqVJCpW1BL8cxPa4nmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=medios.digiscrypt.com;
	spf=pass smtp.mailfrom=medios.digiscrypt.com;
	dkim=pass header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=Va0Lnxzy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6CE606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 07:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=medios.digiscrypt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=medios.digiscrypt.com header.i=@medios.digiscrypt.com header.a=rsa-sha256 header.s=google header.b=Va0Lnxzy
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-681e5bf3614so3461537d50.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 23:55:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798271742; cv=none;
        d=google.com; s=arc-20260327;
        b=nf6+PDBxKr9ecMIElHiFuS8MFT8jpXOuM5cmkrzPbsQNk3dfWK7qmyCzWvufx1P3h0
         kGTKGTE8PaVzqroDapErdFkVSbWHZobaCNEXW6oD29Bro3td+PWzIzEb5L3rIkeTHzVj
         y+zzkshyFfQwdtI3CS3j9ieQBytKkorb6jSSERUvYk5IoLO1wXWQ7GCpFzLZL3Q9wwTK
         VhP37AfxGMJ1pVPzq9U6HhkRmUr9kcN0i7xD7ODsHeezp6r8QDUXk/wD2FefRXWOeDMV
         WFYfFqPn9anSB29ytNLE8hz/0od+RzGs8gGg8l77LiJaUzRX8aQkECGP5+1Mc9DO+02E
         1Uow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=0t7u4+0BcZsNPhd/FfbyAnmGmaub9TGHbPXxSJJqDKY=;
        fh=4lGQI6056MBa4/oovMyIYaKLn+Wz/24RGvUivMmQP8E=;
        b=bwK3Q5oXJ1ygGczP9uZZnzzEjH3khVx5qCzxuT+tCaaQ/eV+WuLqnd6FtDS2yEBh25
         eQ37jeO6NlZR2+WMoHoszmwAShqzCwS+UC9Yi9N1+tkcXO9lb2uQDDC0sHfCaCjihCHV
         MFDLF68YEIeLD19huvNoXuodxTKoK6Otjhj8LBd0jhcYpfPoIG61+strg/1U9TloW3gd
         rvTFxDolqkhFhmzILau9KhKpO4ZQR85C+zwD9o/U2QMWpRMMJBG7Pi8f05hMeQVTi+nP
         +rmq9T5PUyzjPDWakLDFn6yO69AVJCoDzjbJrbNH3u5RNGFTG2RjCSAO8dMHSC9Cla5+
         zaYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=medios.digiscrypt.com; s=google; t=1798271742; x=1798876542; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0t7u4+0BcZsNPhd/FfbyAnmGmaub9TGHbPXxSJJqDKY=;
        b=Va0LnxzyDUrSzYdOjaW1oaynyhSY9G6mwsEVorSB+RvmNcRhnWEaNUkqkVj2QsHBrr
         gihe/a87yPB6PQYRBvTRjmzzCz9exEaPbqGAhOQ74uEcC/zhZneBp7S7kMjhDbjRydiI
         vfs2/MijPlQ2IWcdYJmdAqwUgRM7ph39fLGqrUH+8vk9tAslr+FquPh07U0RpbEOPrar
         MhJqGPjPCZaWrZB1/SdyArHsri0t79ssoyoEIqmNwN1zP8cuuecxH3dBz4f4b4VxEEch
         fKlN+wcKlu1wEeeI+cd2psKWeVTaYgizZJ5b+He/zvPT2K4xrJMaEnNmUtHEaP3dTp6V
         WBOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271742; x=1798876542;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0t7u4+0BcZsNPhd/FfbyAnmGmaub9TGHbPXxSJJqDKY=;
        b=D4mX4PIfSx0Yr+dhsNq6FFBnsHLjhF/OSmYfHceXD9Dmrfr2aXaSaF9zm8UlVIDzJw
         icNsbsrAxZHoH/ebhztIo7ufzJ8Ve68tlCzgJkjlGfw9T5iRIG9A62ZlPi2sNG52iWfi
         XpVsZsNjSacwANUjaFalXEsIwLECekYhLq/HEEYSd/NeE7NBZMOQAov8/IZTpHPnDSO1
         VRt+qwc06581WDLRsKiFP6b2kTeFyar4cwAepRZC05lVgt9/4ISGlCQBQLHWyQL0R6wq
         E4ta+7O678EztXpCaBZB75RT3hKzi+X/mbkUVYOMN435fhius97RVIg3IDProxk7UgDG
         pVJQ==
X-Gm-Message-State: AB4q+uGgqoyZpBDtdoAJc5mzQbh7Kg+waISMCYiMoBus54LwkhmWSUnR
	HapDl6OLrrzhxQAF9JczSqp5qzLLfrCwB8EaZodrCJrf8B3dVGgMb+9smTXcAvLQf3hFwnCjNX2
	IoJKBJUoFKdqnWpcLJhW7o76TU+BgsvN4fPODNA5hcRYYZz88JXbjBw==
X-Gm-Gg: AZFdTZe3XliqJ8IWP0s1P7gyBrsT0URua+X3bh6vqMTWcwaf0R1OpahUJzKmLa736B8
	sIWGGtoam1KDghUu6UsSendgdLeS+a9NLou1xd7S6v88euYTzJO47zTd5zXODxXN2ry4gMsOGcK
	QYpWfRDKly5rT38aRxtoTt1042Kb7Ai3+9J1ejsuGlwJZeCmR42sIY78ZCCGf1x//oCDyh2xs3g
	PxuFp9ohxt9TwCHNKbaDNsYLBGHB58Fctzh1s6j0/ra6FyDWCcoS86puNu2tSuW5cJM/+Qwkbnl
	4voK8TgR7hMesCiP7xXG6ffDBaPQqhdm3/jo6+thx9sPmzhR71zDklAhob5Ejp05sKzrETeMbbu
	y/+s6jEk/Wx+lSm665LBWtmfdvexNA39zXxsuiVbZHHqkeOKkC7FJvNA=
X-Received: by 2002:a05:690e:1514:b0:681:f2d0:67b9 with SMTP id
 956f58d0204a3-6820eb91902mr3136655d50.95.1798271741867; Fri, 25 Dec 2026
 23:55:41 -0800 (PST)
Received: from 796743478778 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Dec 2026 23:55:40 -0800
From: danish bhat <danish@medios.digiscrypt.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:55:40 -0800
X-Gm-Features: Aa3M54rfBdAUqsAUbP1CS7ElshfJMoSSBPr4BE202mPdWINoW1Cvrt0NhTRV4I4
Message-ID: <CAC-O7y4JF9TVnJhXcAewZGmO6b+BQfFD+WegOXw5pVSaBfBVDg@mail.gmail.com>
Subject: [PATCH] unit/test-bass: Add truncated Metadata test
To: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a client test which reads a Broadcast Receive State with truncated
Metadata. Without the fix in shared/bass, LeakSanitizer reports the leak
in a build configured with --enable-asan --enable-lsan.

---
 unit/test-bass.c | 110 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/unit/test-bass.c b/unit/test-bass.c
index 302501249..bd397821d 100644
--- a/unit/test-bass.c
+++ b/unit/test-bass.c
@@ -36,6 +36,7 @@ struct test_data {
 	struct gatt_db *db;
 	struct bt_bass *bass;
 	struct bt_gatt_server *server;
+	struct bt_gatt_client *client;
 	struct queue *ccc_states;
 	size_t iovcnt;
 	struct iovec *iov;
@@ -487,6 +488,53 @@ struct ccc_state {

 #define iov_data(args...) ((const struct iovec[]) { args })

+/* ATT: Read By Type Request (0x08) len 6
+ *   Handle range: 0x0001-0xffff
+ *   Attribute type: Server Supported Features (0x2b3a)
+ * ATT: Error Response (0x01) len 4
+ *   Error: Attribute Not Found (0x0a)
+ * ATT: Read By Group Type Request (0x10) len 6
+ *   Primary (0x2800) and Secondary (0x2801) Service discovery
+ * ATT: Read By Type Request (0x08) len 6
+ *   Include (0x2802) and Characteristic (0x2803) discovery
+ * ATT: Read Request (0x0a) len 2
+ *   Handle: 0x0003 Type: Broadcast Receive State (0x2bc8)
+ * ATT: Read Response (0x0b) len 19
+ *   Source_ID: 1
+ *   Source_Address_Type: Public
+ *   Source_Address: c0:07:e8:8b:69:f2
+ *   Source_Adv_SID: 0x00
+ *   Broadcast_ID: 0x001234
+ *   PA_Sync_State: Not synchronized
+ *   BIG_Encryption: Not encrypted
+ *   Num_Subgroups: 1
+ *     BIS_Sync_State: 0x00000001
+ *     Metadata_Length: 4 (no Metadata follows)
+ */
+#define BASS_CL_TRUNCATED_METADATA \
+	EXCHANGE_MTU, \
+	IOV_DATA(0x08, 0x01, 0x00, 0xff, 0xff, 0x3a, 0x2b), \
+	IOV_DATA(0x01, 0x08, 0x01, 0x00, 0x0a), \
+	IOV_DATA(0x10, 0x01, 0x00, 0xff, 0xff, 0x00, 0x28), \
+	IOV_DATA(0x11, 0x06, 0x01, 0x00, 0x09, 0x00, 0x4f, 0x18), \
+	IOV_DATA(0x10, 0x0a, 0x00, 0xff, 0xff, 0x00, 0x28), \
+	IOV_DATA(0x01, 0x10, 0x0a, 0x00, 0x0a), \
+	IOV_DATA(0x10, 0x01, 0x00, 0xff, 0xff, 0x01, 0x28), \
+	IOV_DATA(0x01, 0x10, 0x01, 0x00, 0x0a), \
+	IOV_DATA(0x08, 0x01, 0x00, 0x09, 0x00, 0x02, 0x28), \
+	IOV_DATA(0x01, 0x08, 0x01, 0x00, 0x0a), \
+	DISC_BASS_CHAR, \
+	IOV_DATA(0x0a, 0x03, 0x00), \
+	IOV_DATA(0x0b, 0x01, 0x00, 0xf2, 0x69, 0x8b, 0xe8, 0x07, 0xc0, \
+			0x00, 0x34, 0x12, 0x00, 0x00, 0x00, 0x01, 0x01, \
+			0x00, 0x00, 0x00, 0x04), \
+	IOV_DATA(0x12, 0x04, 0x00, 0x01, 0x00), \
+	IOV_DATA(0x13), \
+	IOV_DATA(0x0a, 0x06, 0x00), \
+	IOV_DATA(0x0b), \
+	IOV_DATA(0x12, 0x07, 0x00, 0x01, 0x00), \
+	IOV_DATA(0x13)
+
 #define define_test(name, function, _cfg, args...)		\
 	do {							\
 		const struct iovec iov[] = { args };		\
@@ -515,6 +563,7 @@ static void test_teardown(const void *user_data)
 	struct test_data *data = (void *)user_data;

 	bt_bass_unref(data->bass);
+	bt_gatt_client_unref(data->client);
 	bt_gatt_server_unref(data->server);
 	util_iov_free(data->iov, data->iovcnt);

@@ -684,6 +733,57 @@ static void test_server(const void *user_data)
 	bt_att_unref(att);
 }

+static void client_ready_cb(bool success, uint8_t att_ecode, void *user_data)
+{
+	struct test_data *data = user_data;
+
+	g_assert(success);
+
+	data->bass = bt_bass_new(data->db, bt_gatt_client_get_db(data->client),
+								BDADDR_ANY);
+	g_assert(data->bass);
+
+	bt_bass_set_debug(data->bass, print_debug, "bt_bass:", NULL);
+
+	g_assert(bt_bass_attach(data->bass, data->client));
+}
+
+static void test_client(const void *user_data)
+{
+	struct test_data *data = (void *)user_data;
+	struct gatt_db *db;
+	struct bt_att *att;
+	struct io *io;
+
+	io = tester_setup_io(data->iov, data->iovcnt);
+	g_assert(io);
+
+	tester_io_set_complete_func(test_complete_cb);
+
+	att = bt_att_new(io_get_fd(io), false);
+	g_assert(att);
+
+	bt_att_set_debug(att, BT_ATT_DEBUG, print_debug, "bt_att:", NULL);
+
+	data->db = gatt_db_new();
+	g_assert(data->db);
+
+	db = gatt_db_new();
+	g_assert(db);
+
+	data->client = bt_gatt_client_new(db, att, 64, 0);
+	g_assert(data->client);
+
+	bt_gatt_client_set_debug(data->client, print_debug, "bt_gatt_client:",
+						NULL);
+
+	bt_gatt_client_ready_register(data->client, client_ready_cb, data,
+						NULL);
+
+	bt_att_unref(att);
+	gatt_db_unref(db);
+}
+
 static void test_sggit(void)
 {
 	/* BASS/SR/SGGIT/SER/BV-01-C [Service GGIT - Broadcast Scan]
@@ -814,12 +914,22 @@ static void test_spe(void)
 				INVALID_SRC_ID);
 }

+static void test_cl(void)
+{
+	/* Broadcast Receive State with truncated subgroup Metadata is
+	 * rejected without leaking memory.
+	 */
+	define_test("BASS/CL/Truncated Metadata", test_client, NULL,
+				BASS_CL_TRUNCATED_METADATA);
+}
+
 int main(int argc, char *argv[])
 {
 	tester_init(&argc, &argv);

 	test_sggit();
 	test_spe();
+	test_cl();

 	return tester_run();
 }
-- 
2.56.1
