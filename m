Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652229;
	b=245i104POoXwDNiMW3Rm74+45J80pEs3TXf2sMjIZthUgecjofNLQSMcOnETY7oP4fg3
	 nt4BVTdUwVW1+qNIhlUL81uHWXFr08o/WxfY6Gzxc/I0/0q88MrHS3CMMYAZPqyQjVlXC
	 RcT/Ou5K1a6hQ0EIBntoj1LBSwIKE1re8/oDazt2ThPdpjaMnIRKuiZBeQwzuwr4VBUq0
	 3Xz+tdPqn7ccbnJ4wFfQCUAmA1vdITOWEt5lHvlJoib1AiFzadvSzSHtiUIb52Irp8z6/
	 44wtvJhQYPoQ9OAbziMHLS+5OcRiXMfQyE4j5wpnxnDn2B6B/GjteFgtqMHNFv43vvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=aQ4WWq6ejMZjywWLI9SftPkIDUjYZnmhQPrYr1+5nAY=;
	b=J2o7VVgFsnEx7v17UujoNLTBZWxJQSYLI8GZjYwPrGxohBFCiTpB6eaQVf2JbjixrrEl
	 q1qayUSOvrrjgfIzFIoacTdBugzs3o9lt3x0CYtnXEGgFU2jiAn5Jla3mfqKiETrRmNIG
	 vVqLVdgRTSjzPo9ooYGAN8YutR+vYVgqyvaC7h4SkSxPv8xPlcJtrMaPPTqxTE5mqeaAv
	 sk+F6WtMkpSsKNJm68vjwbnHaCNgupxjPmW1+Gegcq2D/jkcw0HsfFhhOFaZGUXqOOYyy
	 jm1EaWCxBQVbiDvsMvLarxcIhFIwpbVdpA7fabT6/MBCt44gq1SULMbAUAq7EgcxUKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yAf3FR/+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FED1606A683
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 17:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FED1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAf3FR/+
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b9217a01f6so59515187b3.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 09:37:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798652227; cv=none;
        d=google.com; s=arc-20260327;
        b=jfKuP94+6YuZcGLDNSHw2Qu2fpXwkrMOGUskKQb5jjU/3wj/BMTaIdmNsq4NzyenSs
         BpgeS2NnWqX7L7D+ztB7jwhRYwhRxGnw+TtdQVlgJqlVcfQ8ixqW9OkaGTx/NzgwUSNd
         2i566fzScBchGGaA9YiMc7ZwknPqKq9+BZIVDH9N+7gcVaEjlV+YeWXS7KyR5pIsoG38
         IjLggh9ip7h1HWrsggYVSvs4RuPNrzBQvHffdpM3CTWOBzyBp+F/9W6VjPo9+a1yGytC
         ft6jtgntk+v4oYZn5UrbGOte//IW6T5YhmfHZ/N/49FQUAMlwuvRxql94SHDAGtgBTW3
         yPcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=aQ4WWq6ejMZjywWLI9SftPkIDUjYZnmhQPrYr1+5nAY=;
        fh=4lGQI6056MBa4/oovMyIYaKLn+Wz/24RGvUivMmQP8E=;
        b=nhLWjzY9W+uqpnwlJifQcwZ+NlkmDxnPm24LnLrlV+LRT/q0vkQN90xrsFtsmZPRVU
         o6lzwr4MovQd7kwI8mY8tzFrviyJ+Eb2HQ4YMQHPFWzwIPLr1xgO6peX7Y+pLvVhVRX3
         iDDRGZJpT8/LaB0ajJvT29fGV59ZR2qSmh2g0BPfQiZ6EGQfdI7nEdN9o8k61G1+AhRe
         9Gqw7NBWjsSZuh5cD5GNDYhUuPxsFQNlRagLFLGhouxWGSAAlzacX2vIncxwuTGs5bQB
         n9iwE7hbx23VHLJNrL+M45OUeyTnNx5am0gADvYQ21TidiIHdtnezhmIhUfhKALmyHqB
         9ZFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652227; x=1799257027; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aQ4WWq6ejMZjywWLI9SftPkIDUjYZnmhQPrYr1+5nAY=;
        b=yAf3FR/+9xUHagp+pyZZyInyucL8YFQui8pWlzW9/A1+Y4gy67K3nDte7vXGpmg1hh
         jgVYknV39/dWXXdbJhwwAXwBUTblTqoijCsHAcRhPX2Kxk5VR13g1pLC3k41rxVBPL6g
         rvbyV4wZo56CNWTKI9Z31YtlFSDDOfqG8/dqdQNqtQirRes+lnymOF5rkAroOHCgak6l
         KZmfrYuy9Cj3XiNxjxnaSaHp4P1Hp+nBKmJiJ7xPtmjymXqxS59zxg++6LWgzuEBoVGb
         nLE6TNybaWKMkz3hkuBOXrDZ+StKTnUYgv8Ve+XMKXg4CvRQo0yBb8rCLsordrxk1iJF
         zeTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652227; x=1799257027;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQ4WWq6ejMZjywWLI9SftPkIDUjYZnmhQPrYr1+5nAY=;
        b=17rg3n9RlEOAQte0+71JsJ53Rm2ynEp8c1zUHtZme9GDr0khhoa5BkRXzSuoqkLa9z
         JAX+nnyUH7Mt8TTS7xiaQuBdbEbFC+EpZCDi1Z4uTyl5Ht/MuaxXS54zWVzOaN1lB9f6
         he9cQknIQt2JENOOVYaUj8XnPQcMVzB/YJ8ADxgcaVGflh6cX+vDpTokDqWhjHtix8pF
         u7fOZ3UvIQp3ASp19BMG8i9bbVb+MkFy1WDA7opq2ncurJIhiDaUYwLBJVSXvH+v1oGI
         /peFXjjIHWbls38h50G/zwxbd2/2nfjkmuqLTnKhpRH8b7uM6QuF3BeFdQEAACCYPuo5
         DqGg==
X-Gm-Message-State: AB4q+uH+5hRedms/PivSTRXc9C9hRnMWMxyby2slM43NioQRGjQjwSGI
	Nbg0LKxYiID0Q7ixW7mlAxReYT+SaZaomysqrjLOxe6bUWvVFoLHen2+LpKDfmDG1+io7VGY7LR
	VvY5EIPTjhUnRxM+ZOKoZXWDcS2vmWuisqT3I+VRDdkOd
X-Gm-Gg: AZFdTZdFYEZ6W162RJRq7OD+AhepyGEQXlTYZUoQaCBOxZnIE6qvJSn79XjHa5agBqt
	7hYK0/vS6nOQBZhbbjVnSecqkLuWpdWBmpyh77GXSpSdknW8z6nCskepmhjy1BmxqyPNOqsyJo1
	sUyxIHdoWHHdj0MTxAVxI/7EDXd4S+nbgj28gvwuGjKlJYWUVImmjFHTW5x6GMwwDTDjHtci+I0
	9HWNqPWgJZ5vnhssFUL5CXy/YujxCGGLKF2/R5eYz0qw/u4n670KMn2VWfHhYvSud6TEtDW2erB
	2VTkj0OKJVfJuO2vSWr/8spjcGta2CWuJZfJ4r/qVgrOuzEGcwpA4lTUdYnRckxHul9GjX/KR8r
	LAjkTYurhFTnGQc2tP9AzDz34c0ITQFlnKHQv8u2Unq5nX0MuoDv0154WEg==
X-Received: by 2002:a05:690c:a85c:10b0:8b8:ec8c:8ba9 with SMTP id
 00721157ae682-8b919220e1amr60477487b3.18.1798652227388; Wed, 30 Dec 2026
 09:37:07 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 09:37:05 -0800
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yongyin Meng <mengslwyts@gmail.com>
Date: Wed, 30 Dec 2026 09:37:05 -0800
X-Gm-Features: Aa3M54r-H9AFiDpwHaxZjKkfTbiIRx12-gJ7KrPF0ppgngyylZYWsipWSnbIHiQ
Message-ID: <CAGutVTOCf8Od5H7gi-etr386wt=tYbXz0gjdkMdqZbbU1szeRA@mail.gmail.com>
Subject: [PATCH] shared/hog: Read uncached PnP ID before creating UHID device
To: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The Device Information profile can finish after the HoG report map, so
the kernel can receive a HID device with vendor and product both zero.
Read the PnP ID on the HoG GATT client so its existing idle handling
waits for the identity. Continue without it when the characteristic is
absent or unreadable.

Cover the UHID identity for the uncached, absent and failed read paths.

Signed-off-by: slwyts <mengslwyts@gmail.com>
---
 src/shared/hog.c | 57 ++++++++++++++++++++++++++++
 unit/test-hog.c  | 97 +++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 148 insertions(+), 6 deletions(-)

diff --git a/src/shared/hog.c b/src/shared/hog.c
index 1ef886e4..6dc5e208 100644
--- a/src/shared/hog.c
+++ b/src/shared/hog.c
@@ -67,6 +67,7 @@
 #define HOG_INFO_FLAG_SCI_LOW_POWER	0x08

 #define HID_INFO_SIZE			4
+#define PNP_ID_SIZE			7

 struct bt_hog {
 	int			ref_count;
@@ -1379,6 +1380,55 @@ static void discovery_idle(void *user_data)
 	create_uhid(hog);
 }

+static void find_pnp_id(struct gatt_db_attribute *attr, void *user_data)
+{
+	uint16_t *handle = user_data;
+	bt_uuid_t uuid, device_info;
+
+	if (*handle || !gatt_db_attribute_get_service_data(attr, NULL, NULL,
+								NULL, &uuid))
+		return;
+
+	bt_string_to_uuid(&device_info, DEVICE_INFORMATION_UUID);
+
+	if (!bt_uuid_cmp(&uuid, &device_info))
+		*handle = gatt_db_attribute_get_handle(attr);
+}
+
+static void pnp_id_read_cb(bool success, uint8_t att_ecode,
+					const uint8_t *value, uint16_t length,
+					void *user_data)
+{
+	struct bt_hog *hog = user_data;
+
+	if (!success) {
+		DBG(hog, "PnP ID read failed: 0x%02x", att_ecode);
+		return;
+	}
+
+	if (length != PNP_ID_SIZE) {
+		DBG(hog, "Malformed PnP ID: length %u", length);
+		return;
+	}
+
+	hog->vendor = get_le16(&value[1]);
+	hog->product = get_le16(&value[3]);
+	hog->version = get_le16(&value[5]);
+}
+
+static void read_pnp_id(struct bt_hog *hog)
+{
+	uint16_t handle = 0;
+	bt_uuid_t uuid;
+
+	bt_string_to_uuid(&uuid, PNPID_UUID);
+	gatt_db_find_by_type(hog->db, 0x0001, 0xffff, &uuid, find_pnp_id,
+								&handle);
+
+	if (handle)
+		read_char(hog, handle, false, pnp_id_read_cb, hog);
+}
+
 bool bt_hog_attach(struct bt_hog *hog, struct bt_gatt_client *client)
 {
 	const struct queue_entry *entry;
@@ -1408,6 +1458,13 @@ bool bt_hog_attach(struct bt_hog *hog, struct
bt_gatt_client *client)
 	if (created)
 		uhid_register(hog);

+	/*
+	 * DeviceInfo may not have read the peer's identity yet. Read it on
+	 * this client so UHID creation waits for the result.
+	 */
+	if (!created && !hog->vendor && !hog->product)
+		read_pnp_id(hog);
+
 	DBG(hog, "HoG discovering characteristics");
 	gatt_db_service_foreach_char(hog->attr, foreach_hog_chrc, hog);

diff --git a/unit/test-hog.c b/unit/test-hog.c
index be695298..38326fba 100644
--- a/unit/test-hog.c
+++ b/unit/test-hog.c
@@ -74,6 +74,7 @@
 #define HOG_GATT_CLIENT_MTU	64

 #define REPORT_MAP_LEN		73
+#define PNP_ID_HANDLE		0x21

 enum action {
 	ACT_NONE,
@@ -91,8 +92,16 @@ enum action {
 	ACT_SCI,
 };

+enum pnp_identity {
+	PNP_ID_CACHED,
+	PNP_ID_READ,
+	PNP_ID_MISSING,
+	PNP_ID_UNREADABLE,
+};
+
 struct test_config {
 	enum action action;
+	enum pnp_identity identity;
 	/* Number of uHID devices created, once the Report Map is read */
 	unsigned int creates;
 	/* HID SCI modes to enable, the second once the first is notified */
@@ -160,7 +169,8 @@ static void print_debug(const char *str, void *user_data)

 static void test_done(struct test_data *data)
 {
-	if (data->io_done && data->uhid_done && data->sci_done)
+	if (data->io_done && data->uhid_done && data->sci_done &&
+					data->created >= data->cfg->creates)
 		tester_test_passed();
 }

@@ -311,10 +321,31 @@ static bool uhid_read(struct io *io, void *user_data)
 	g_assert_cmpint(len, ==, sizeof(ev));

 	if (ev.type == UHID_CREATE2) {
+		uint16_t vendor, product, version;
+
+		switch (data->cfg->identity) {
+		case PNP_ID_CACHED:
+			vendor = 0x0002;
+			product = 0x0001;
+			version = 0x0001;
+			break;
+		case PNP_ID_READ:
+			vendor = 0x0022;
+			product = 0x5081;
+			version = 0x0001;
+			break;
+		case PNP_ID_MISSING:
+		case PNP_ID_UNREADABLE:
+			vendor = 0;
+			product = 0;
+			version = 0;
+			break;
+		}
+
 		g_assert_cmpstr((char *) ev.u.create2.name, ==, "bluez-hog");
-		g_assert_cmpint(ev.u.create2.vendor, ==, 0x0002);
-		g_assert_cmpint(ev.u.create2.product, ==, 0x0001);
-		g_assert_cmpint(ev.u.create2.version, ==, 0x0001);
+		g_assert_cmpint(ev.u.create2.vendor, ==, vendor);
+		g_assert_cmpint(ev.u.create2.product, ==, product);
+		g_assert_cmpint(ev.u.create2.version, ==, version);
 		g_assert_cmpint(ev.u.create2.bus, ==, BUS_BLUETOOTH);
 		g_assert_cmpint(ev.u.create2.rd_size, ==,
 				data->cfg->report_map_len ?
@@ -328,6 +359,7 @@ static bool uhid_read(struct io *io, void *user_data)
 		if (++data->created == data->cfg->creates)
 			do_action(data);

+		test_done(data);
 		return true;
 	}

@@ -361,9 +393,30 @@ static void sci_mode_cb(uint8_t mode, void *user_data)
 	test_done(data);
 }

+static void add_pnp_id(struct bt_gatt_client *client)
+{
+	struct gatt_db *db = bt_gatt_client_get_db(client);
+	struct gatt_db_attribute *service, *attr;
+	bt_uuid_t uuid;
+
+	bt_string_to_uuid(&uuid, DEVICE_INFORMATION_UUID);
+	service = gatt_db_add_service(db, &uuid, true, 3);
+	g_assert(service);
+
+	bt_string_to_uuid(&uuid, PNPID_UUID);
+	attr = gatt_db_service_add_characteristic(service, &uuid,
+						BT_ATT_PERM_READ,
+						BT_GATT_CHRC_PROP_READ,
+						NULL, NULL, NULL);
+	g_assert(attr);
+	g_assert_cmpuint(gatt_db_attribute_get_handle(attr), ==, PNP_ID_HANDLE);
+	g_assert(gatt_db_service_set_active(service, true));
+}
+
 static void test_hog(const void *user_data)
 {
 	struct test_data *data = (void *) user_data;
+	bool cached = data->cfg->identity == PNP_ID_CACHED;
 	struct io *io;
 	int fds[2];

@@ -386,8 +439,13 @@ static void test_hog(const void *user_data)
 	/* Not closed by bt_hog, see test_teardown */
 	data->uhid_fd = fds[0];

-	data->hog = bt_hog_new(fds[0], "bluez-hog", 0x0002, 0x0001, 0x0001,
-								0, NULL);
+	if (data->cfg->identity == PNP_ID_READ ||
+				data->cfg->identity == PNP_ID_UNREADABLE)
+		add_pnp_id(data->client);
+
+	data->hog = bt_hog_new(fds[0], "bluez-hog", cached ? 0x0002 : 0,
+					cached ? 0x0001 : 0,
+					cached ? 0x0001 : 0, 0, NULL);
 	g_assert(data->hog);

 	bt_hog_set_debug(data->hog, print_debug, "bt_hog: ", NULL);
@@ -886,6 +944,21 @@ static const struct test_config cfg_attach = {
 	.creates = 1,
 };

+static const struct test_config cfg_pnp_read = {
+	.creates = 1,
+	.identity = PNP_ID_READ,
+};
+
+static const struct test_config cfg_pnp_missing = {
+	.creates = 1,
+	.identity = PNP_ID_MISSING,
+};
+
+static const struct test_config cfg_pnp_unreadable = {
+	.creates = 1,
+	.identity = PNP_ID_UNREADABLE,
+};
+
 static const struct test_config cfg_long_report_map = {
 	.action = ACT_NONE,
 	.creates = 1,
@@ -1006,6 +1079,18 @@ int main(int argc, char *argv[])
 {
 	tester_init(&argc, &argv);

+	define_test("HOG/Read uncached PnP ID",
+			setup_basic, &cfg_pnp_read,
+			READ(PNP_ID_HANDLE, 0x01, 0x22, 0x00, 0x81, 0x50,
+					0x01, 0x00), ATTACH);
+	define_test("HOG/Absent PnP ID",
+			setup_basic, &cfg_pnp_missing, ATTACH);
+	define_test("HOG/Unreadable PnP ID",
+			setup_basic, &cfg_pnp_unreadable,
+			IOV_DATA(0x0a, PNP_ID_HANDLE, 0x00),
+			IOV_DATA(0x01, 0x0a, PNP_ID_HANDLE, 0x00, 0x02),
+			ATTACH);
+
 	/* Discovery */
 	define_test("HOGP/RH/HGDC/BV-03-C [Discover Report Characteristics]",
 			setup_multi, &cfg_multi_attach,
-- 
2.53.0
