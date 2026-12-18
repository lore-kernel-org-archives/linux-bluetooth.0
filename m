Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579329;
	b=MDFOFvqain3l+2kUz3ZV299WGLskO/XAJ9/nqAl7Uxa01484+rIB4hEsdy1cJ8GfSDSX
	 8CY9RrwJFRCiNNvlb6AI/Nj7JwitQEdZCGDnJqYN9stS7XWydLV6JHOP9pDnl0c0P4C2K
	 OsQd/O/Orfe7N1Tn0Nu2qE/SoehKLyi3XAJ6GDVYdrz88v7j9PAbgdGwGm4CHmkuAEqWD
	 gmBFAJY9z1l4CweMG1IXShRpGwY1NqVf+9T96oDLw+sflPuegi3SMdHgvlC+FqctHcO3c
	 W9bxO/UZrk2VL9M01kQ6ewoByt0fLjkZCt+Kkg7TCBbF/bNO/jUfhDXc6BQmm21p5FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AI1hfTHIydnvLorRqerETXpYH3rmYDNkUjXwUcp0GVU=;
	b=F/1BXYDPV1z+wmoakvgbBpvEMXi1rV0YrPcU4iowR85kyYRPRCsV/tkeoA5Hm6PxEDDd
	 aBu+TUwI3KeZGc8CC8mV29Lcatje8s3/3qoKYCCBs54QEf+gjOKyR2HqGLW1Wh0s+tw4M
	 TplROfLgP4+dxrThitGma322whgTiXPOt6KsUTj7FCiDR5skWkfANHJxqZMPMXF6sL/5V
	 MO0wKpmF+9DXP0ElM+2FqHAdgnmpnJhUeHqTVcJjAbCx3W4xGBg/dIeTqKKiIZ8UeywWY
	 xsso5p36erNN3R59rPjD08MTt8qtVWCUdDSZMYUkRazvBncmqukWLMEuvK+Vtn3gTHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=aseDiP80;
	arc=none smtp.remote-ip=74.125.230.71
Received: from mail-lr2-f7.google.com (mail-lr2-f7.google.com [74.125.230.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44B7606A332
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 07:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44B7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=aseDiP80
Received: by mail-lr2-f7.google.com with SMTP id 38308e7fff4ca-3b03374ca92so8424571fa.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797579327; x=1798184127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AI1hfTHIydnvLorRqerETXpYH3rmYDNkUjXwUcp0GVU=;
        b=aseDiP80C9o3fBw+Wosd/LYVPHJ+QKRr/f7d2X3b5HOU1hBO/MrPGoK26wAnMBMIyc
         cFzeiIo/FN1EGhbGT6oc5Gv8RyW5lQUeaA4T8aeAsWZ1luafMYMfAal09xpknKZSSnVt
         MNmAb2ATZd0XCgf0blQl5s004sf/eabt9KusM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579327; x=1798184127;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AI1hfTHIydnvLorRqerETXpYH3rmYDNkUjXwUcp0GVU=;
        b=aCLjk+3N2irOpH19JzNNTmh+FXHuZBQhRd7XenOiKSS+QEIEnTpmXtab9OB5ZB8CIl
         WWhoeqtkkIXvdAH5AyqPdll8ldC2JATQb+fGP5IB9Czuomp7WuDHxBaAsjQEfI4M4NhI
         kuzTK33Oyb64XtNhSVcQWLXzEDuP2atftYbNPHagt6+vK4LR/ig1ysO3za9jvmy8R1Rh
         3uZ5lG76jxLjmP7Ug8cDCsKp9/2u52tiueLeOt+dX0DgcsAeureSIiLF7FLx6eixd1rK
         TqRkjAR7Zft9tW2J8qRbqWNsJsqP8w9l07K+bgyel9MYGXs4V0UpXCp8eJiwzqM/Kqx/
         7lnQ==
X-Gm-Message-State: AB4q+uFThniueMV8kVOpq/opqhB0udm0etHeH8wrswzm5AYziGPeuDjB
	KjU1RRO3AKSpaVotmxhZXz8+M2iZ6VSwdXVd6Qv7++2Moxc6sDZGJLLG7gRYG3u9kIDeBHC9XA9
	3jbs08rWUUxRt
X-Gm-Gg: AZFdTZf5QJA2Ujp+qhEPC5wRl8o8dbtc3il1FBn9lhT+BmPh3sjtiY+DIbSGh/DHYuV
	ypCn/F8BP8tJX/cegzfuzjr3qUvHuil01uPCX4tyNn8pFV5SwEzsQ8gSM9vwOLXJL26IaVpuBE3
	cekXUMF4CfqSG20MhL8jYXG+lX0ktgykAD8mYU8vwipkNelGtcnsH3sye8KLiuF23dpAZNNxvwD
	zrMDeGsd+X+c2gmGyEPQwdN1F11u1F0WU9vqgbMpyH0FGyjc5/rpJ8AwktZTIlONYJZTuRPNZbI
	vCmRK87pTHZdqOx/xtaOoH72jhAbbACdXtO+PR4og6mkcMBFABTlNgF3uHZO6BlGgHnkhSPYrZw
	Rqu8G27pcCtsrrpcPEG1oMtYj04S9tBp7Y7aw2DiPVNZLad8Oqe4aPzlewUd2OUyJgUKcm63xJw
	GR7Lg9cr1KDy1t2xOx7vqORM4QWLcl+tM+5U3QBoZIvxss8w/ScScJKX++qYmYtQp+PzyoW8Pk2
	zbzneZk3nRoRCTz2eM1XcsY7032/EZTbatdG503lNY4nnHW/xSde5ocrs4dW699YmGuXxQZrrqu
	aduNk4u0KN569/4PX2em9SlymYLcXPd7IQxh5YplVutR/71BYykJBDdMfWgmnSS5d/CHmrtNR5X
	KJPpJUpgdA8d6uFM41C2793oXfFOxS3CTgP38BIgLYacBDx4OeaptqwQ=
X-Received: by 2002:a05:6512:400a:b0:5c5:4a99:2c8c with SMTP id 2adb3069b0e04-5c55ac45dc2mr1228041e87.4.1797579326725;
        Thu, 17 Dec 2026 23:35:26 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56d5ad75esm249976e87.35.2026.12.17.23.35.26
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:26 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 3/5] avrcp: Add Cover Art responder
Date: Fri, 18 Dec 2026 08:35:21 +0100
Message-ID: <20261218073523.2713073-4-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218073523.2713073-1-asbjorn@hanafjedle.net>
References: <20261218073523.2713073-1-asbjorn@hanafjedle.net>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the BIP responder of the AVRCP 1.6 Cover Art feature in the target
role: an OBEX over L2CAP (ERTM, dynamic PSM) server accepting the Cover
Art target and serving GetImageProperties, GetImage and
GetLinkedThumbnail for the image handles it assigns to local JPEG files.

Only a device whose AVRCP control connection was accepted gets a BIP
connection. Image variants are not generated: the native image is
described and served; it is the linked thumbnail when it is a 200*200
JPEG, and a request for another size or encoding is not accepted. gobex
is now built into bluetoothd for this.

Assisted-by: Claude:claude-opus-5-5
---
 Makefile.plugins                 |   5 +-
 profiles/audio/avrcp-cover-art.c | 757 +++++++++++++++++++++++++++++++
 profiles/audio/avrcp-cover-art.h |  19 +
 3 files changed, 780 insertions(+), 1 deletion(-)
 create mode 100644 profiles/audio/avrcp-cover-art.c
 create mode 100644 profiles/audio/avrcp-cover-art.h

diff --git a/Makefile.plugins b/Makefile.plugins
index 74b09cc64..a6d55e7cc 100644
--- a/Makefile.plugins
+++ b/Makefile.plugins
@@ -39,7 +39,10 @@ builtin_sources += profiles/audio/control.h profiles/audio/control.c \
 			profiles/audio/avrcp.h profiles/audio/avrcp.c \
 			profiles/audio/avrcp-parse.h \
 			profiles/audio/avrcp-parse.c \
-			profiles/audio/avrcp-player.c
+			profiles/audio/avrcp-player.c \
+			profiles/audio/avrcp-cover-art.h \
+			profiles/audio/avrcp-cover-art.c \
+			$(gobex_sources)
 endif
 
 if NETWORK
diff --git a/profiles/audio/avrcp-cover-art.c b/profiles/audio/avrcp-cover-art.c
new file mode 100644
index 000000000..07853f34c
--- /dev/null
+++ b/profiles/audio/avrcp-cover-art.c
@@ -0,0 +1,757 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ *
+ *  BlueZ - Bluetooth protocol stack for Linux
+ *
+ *  Copyright (C) 2026  Asbjørn Enge
+ *
+ */
+
+/*
+ * AVRCP Cover Art (target role): a BIP responder, as described in AVRCP
+ * 1.6 section 5.14, serving the cover art of the local players over an
+ * OBEX over L2CAP channel.
+ */
+
+#ifdef HAVE_CONFIG_H
+#include <config.h>
+#endif
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <stdint.h>
+#include <stdbool.h>
+#include <string.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <unistd.h>
+#include <sys/types.h>
+#include <sys/stat.h>
+
+#include <glib.h>
+
+#include "bluetooth/bluetooth.h"
+#include "bluetooth/uuid.h"
+
+#include "btio/btio.h"
+#include "gobex/gobex.h"
+
+#include "src/adapter.h"
+#include "src/device.h"
+#include "src/service.h"
+#include "src/log.h"
+#include "src/shared/queue.h"
+#include "src/shared/util.h"
+
+#include "avrcp-cover-art.h"
+
+#define COVER_ART_UUID \
+	"\x71\x63\xDD\x54\x4A\x7E\x11\xE2\xB4\x7C\x00\x50\xC2\x49\x00\x48"
+#define COVER_ART_UUID_LEN	16
+
+#define HDR_IMG_HANDLE		0x30
+#define HDR_IMG_DESCRIPTOR	0x71
+
+#define TYPE_PROPERTIES		"x-bt/img-properties"
+#define TYPE_IMAGE		"x-bt/img-img"
+#define TYPE_THUMBNAIL		"x-bt/img-thm"
+
+#define COVER_ART_MTU		32767
+#define HANDLE_LEN		7
+#define HANDLE_MAX		9999999
+#define MAX_IMAGES		8
+#define THUMBNAIL_PIXELS	200
+
+struct cover_art_image {
+	char handle[HANDLE_LEN + 1];
+	char *path;
+	dev_t dev;
+	ino_t ino;
+	off_t size;
+	struct timespec mtime;
+	uint16_t width;
+	uint16_t height;
+};
+
+struct cover_art_session {
+	struct avrcp_cover_art *ca;
+	GIOChannel *io;
+	GObex *obex;
+	bdaddr_t dst;
+	bool connected;
+
+	/* Current GET operation */
+	char *type;
+	char *handle;
+	char *descriptor;
+	guint transfer;
+	int fd;
+	GString *body;
+	gsize offset;
+};
+
+struct avrcp_cover_art {
+	struct btd_adapter *adapter;
+	GIOChannel *io;
+	uint16_t psm;
+	struct queue *sessions;
+	struct queue *images;
+	unsigned int next_handle;
+};
+
+static bool is_sof(uint8_t marker)
+{
+	switch (marker) {
+	case 0xc4: /* DHT */
+	case 0xc8: /* JPG */
+	case 0xcc: /* DAC */
+		return false;
+	}
+
+	return marker >= 0xc0 && marker <= 0xcf;
+}
+
+/*
+ * Check that the file is a JPEG image and read its dimensions from its
+ * Start Of Frame segment. The dimensions are left at 0 if not found.
+ */
+static bool jpeg_get_size(int fd, uint16_t *width, uint16_t *height)
+{
+	uint8_t buf[9];
+	off_t pos;
+
+	*width = 0;
+	*height = 0;
+
+	/* SOI */
+	if (pread(fd, buf, 2, 0) != 2 || buf[0] != 0xff || buf[1] != 0xd8)
+		return false;
+
+	pos = 2;
+
+	while (pread(fd, buf, 4, pos) == 4) {
+		uint16_t len;
+
+		if (buf[0] != 0xff)
+			break;
+
+		/* Fill bytes */
+		if (buf[1] == 0xff) {
+			pos++;
+			continue;
+		}
+
+		/* SOS or EOI: no frame header before the image data */
+		if (buf[1] == 0xda || buf[1] == 0xd9)
+			break;
+
+		len = get_be16(&buf[2]);
+		if (len < 2)
+			break;
+
+		if (is_sof(buf[1])) {
+			if (len >= 7 && pread(fd, buf, 9, pos) == 9) {
+				*height = get_be16(&buf[5]);
+				*width = get_be16(&buf[7]);
+			}
+			break;
+		}
+
+		pos += 2 + len;
+	}
+
+	return true;
+}
+
+static void image_free(void *data)
+{
+	struct cover_art_image *image = data;
+
+	free(image->path);
+	free(image);
+}
+
+static bool image_match_path(const void *data, const void *user_data)
+{
+	const struct cover_art_image *image = data;
+
+	return !strcmp(image->path, user_data);
+}
+
+static bool image_match_handle(const void *data, const void *user_data)
+{
+	const struct cover_art_image *image = data;
+
+	return !strcmp(image->handle, user_data);
+}
+
+static bool image_is_current(const struct cover_art_image *image,
+						const struct stat *st)
+{
+	return image->dev == st->st_dev && image->ino == st->st_ino &&
+			image->size == st->st_size &&
+			image->mtime.tv_sec == st->st_mtim.tv_sec &&
+			image->mtime.tv_nsec == st->st_mtim.tv_nsec;
+}
+
+static struct cover_art_image *image_new(struct avrcp_cover_art *ca,
+						const char *path, int fd,
+						const struct stat *st)
+{
+	struct cover_art_image *image;
+	uint16_t width, height;
+
+	if (!jpeg_get_size(fd, &width, &height)) {
+		DBG("%s is not a JPEG image", path);
+		return NULL;
+	}
+
+	image = new0(struct cover_art_image, 1);
+	snprintf(image->handle, sizeof(image->handle), "%07u",
+							ca->next_handle);
+	image->path = strdup(path);
+	image->dev = st->st_dev;
+	image->ino = st->st_ino;
+	image->size = st->st_size;
+	image->mtime = st->st_mtim;
+	image->width = width;
+	image->height = height;
+
+	if (++ca->next_handle > HANDLE_MAX)
+		ca->next_handle = 1;
+
+	DBG("%s handle %s %ux%u", path, image->handle, width, height);
+
+	return image;
+}
+
+const char *avrcp_cover_art_get_handle(struct avrcp_cover_art *ca,
+							const char *path)
+{
+	struct cover_art_image *image;
+	struct stat st;
+	int fd;
+
+	if (!ca || !path)
+		return NULL;
+
+	fd = open(path, O_RDONLY | O_NONBLOCK | O_CLOEXEC);
+	if (fd < 0)
+		return NULL;
+
+	if (fstat(fd, &st) < 0 || !S_ISREG(st.st_mode)) {
+		close(fd);
+		return NULL;
+	}
+
+	image = queue_find(ca->images, image_match_path, path);
+	if (image) {
+		if (image_is_current(image, &st)) {
+			close(fd);
+			return image->handle;
+		}
+
+		/* The file has changed: give it a new handle */
+		queue_remove(ca->images, image);
+		image_free(image);
+	}
+
+	image = image_new(ca, path, fd, &st);
+	close(fd);
+
+	if (!image)
+		return NULL;
+
+	queue_push_tail(ca->images, image);
+
+	while (queue_length(ca->images) > MAX_IMAGES)
+		image_free(queue_pop_head(ca->images));
+
+	return image->handle;
+}
+
+static bool session_match_dst(const void *data, const void *user_data)
+{
+	const struct cover_art_session *session = data;
+
+	return session->connected && !bacmp(&session->dst, user_data);
+}
+
+bool avrcp_cover_art_is_connected(struct avrcp_cover_art *ca,
+						const bdaddr_t *dst)
+{
+	if (!ca)
+		return false;
+
+	return queue_find(ca->sessions, session_match_dst, dst);
+}
+
+uint16_t avrcp_cover_art_get_psm(struct avrcp_cover_art *ca)
+{
+	return ca ? ca->psm : 0;
+}
+
+static void get_reset(struct cover_art_session *session)
+{
+	free(session->type);
+	session->type = NULL;
+
+	free(session->handle);
+	session->handle = NULL;
+
+	free(session->descriptor);
+	session->descriptor = NULL;
+
+	if (session->fd >= 0) {
+		close(session->fd);
+		session->fd = -1;
+	}
+
+	if (session->body) {
+		g_string_free(session->body, TRUE);
+		session->body = NULL;
+	}
+
+	session->offset = 0;
+}
+
+static void session_free(void *data)
+{
+	struct cover_art_session *session = data;
+
+	if (session->transfer)
+		g_obex_cancel_transfer(session->transfer, NULL, NULL);
+
+	get_reset(session);
+
+	g_io_channel_shutdown(session->io, TRUE, NULL);
+	g_io_channel_unref(session->io);
+	g_obex_unref(session->obex);
+	free(session);
+}
+
+static gssize get_data(void *buf, gsize len, gpointer user_data)
+{
+	struct cover_art_session *session = user_data;
+	gssize ret;
+
+	if (session->body) {
+		ret = MIN(len, session->body->len - session->offset);
+		memcpy(buf, session->body->str + session->offset, ret);
+		session->offset += ret;
+		return ret;
+	}
+
+	ret = read(session->fd, buf, len);
+	if (ret < 0)
+		return -errno;
+
+	return ret;
+}
+
+static void transfer_complete(GObex *obex, GError *err, gpointer user_data)
+{
+	struct cover_art_session *session = user_data;
+
+	if (err)
+		DBG("transfer failed: %s", err->message);
+	else
+		DBG("transfer complete");
+
+	session->transfer = 0;
+	get_reset(session);
+}
+
+static uint8_t send_properties(struct cover_art_session *session,
+					const struct cover_art_image *image)
+{
+	GString *xml;
+
+	xml = g_string_new("<image-properties version=\"1.0\" handle=\"");
+	g_string_append_printf(xml, "%s\">\n", image->handle);
+
+	/* The native image only: variants are not generated. A native
+	 * image of 200*200 is its own thumbnail.
+	 */
+	g_string_append_printf(xml, "<native encoding=\"JPEG\" "
+				"pixel=\"%u*%u\" size=\"%llu\"/>\n",
+				image->width, image->height,
+				(unsigned long long) image->size);
+
+	g_string_append(xml, "</image-properties>\n");
+
+	session->body = xml;
+	session->offset = 0;
+
+	session->transfer = g_obex_get_rsp(session->obex, get_data,
+						transfer_complete, session,
+						NULL, G_OBEX_HDR_INVALID);
+	if (!session->transfer)
+		return G_OBEX_RSP_INTERNAL_SERVER_ERROR;
+
+	return G_OBEX_RSP_SUCCESS;
+}
+
+/* The native JPEG, as the image, or as its linked thumbnail when it is
+ * 200*200 (handle_get).
+ */
+static uint8_t send_image(struct cover_art_session *session,
+					const struct cover_art_image *image)
+{
+	struct stat st;
+
+	session->fd = open(image->path, O_RDONLY | O_NONBLOCK | O_CLOEXEC);
+	if (session->fd < 0)
+		return G_OBEX_RSP_NOT_FOUND;
+
+	if (fstat(session->fd, &st) < 0 || !image_is_current(image, &st)) {
+		DBG("%s has changed", image->path);
+		return G_OBEX_RSP_NOT_FOUND;
+	}
+
+	session->transfer = g_obex_get_rsp(session->obex, get_data,
+						transfer_complete, session,
+						NULL, G_OBEX_HDR_LENGTH,
+						(guint32) st.st_size,
+						G_OBEX_HDR_INVALID);
+	if (!session->transfer)
+		return G_OBEX_RSP_INTERNAL_SERVER_ERROR;
+
+	return G_OBEX_RSP_SUCCESS;
+}
+
+static bool attr_value(const char *xml, const char *name, char *value,
+								size_t len)
+{
+	char key[32];
+	const char *start, *end;
+
+	snprintf(key, sizeof(key), "%s=\"", name);
+	start = strstr(xml, key);
+	if (!start)
+		return false;
+	start += strlen(key);
+	end = strchr(start, '"');
+	if (!end || (size_t) (end - start) >= len)
+		return false;
+	memcpy(value, start, end - start);
+	value[end - start] = '\0';
+	return true;
+}
+
+/* An Image Descriptor asks for an encoding and a size (or a range of
+ * sizes): only the native JPEG can be served, as nothing is converted.
+ */
+static bool descriptor_matches(const char *descriptor,
+					const struct cover_art_image *image)
+{
+	char value[64];
+	unsigned int w1, h1, w2, h2;
+
+	if (attr_value(descriptor, "encoding", value, sizeof(value)) &&
+					strcasecmp(value, "JPEG"))
+		return false;
+
+	if (!attr_value(descriptor, "pixel", value, sizeof(value)) ||
+							!value[0])
+		return true;
+
+	if (sscanf(value, "%u*%u-%u*%u", &w1, &h1, &w2, &h2) == 4)
+		return image->width >= w1 && image->width <= w2 &&
+			image->height >= h1 && image->height <= h2;
+
+	if (sscanf(value, "%u*%u", &w1, &h1) == 2)
+		return image->width == w1 && image->height == h1;
+
+	return false;
+}
+
+static uint8_t handle_get(struct cover_art_session *session)
+{
+	struct avrcp_cover_art *ca = session->ca;
+	struct cover_art_image *image;
+
+	DBG("type %s handle %s", session->type, session->handle);
+
+	if (!session->type || !session->handle)
+		return G_OBEX_RSP_BAD_REQUEST;
+
+	image = queue_find(ca->images, image_match_handle, session->handle);
+	if (!image)
+		return G_OBEX_RSP_NOT_FOUND;
+
+	if (!strcmp(session->type, TYPE_PROPERTIES))
+		return send_properties(session, image);
+
+	if (!strcmp(session->type, TYPE_THUMBNAIL)) {
+		/* The thumbnail is 200*200 JPEG: not a larger image sent
+		 * as it is
+		 */
+		if (image->width != THUMBNAIL_PIXELS ||
+					image->height != THUMBNAIL_PIXELS) {
+			DBG("%s is %ux%u: no thumbnail", image->handle,
+						image->width, image->height);
+			return G_OBEX_RSP_NOT_FOUND;
+		}
+		return send_image(session, image);
+	}
+
+	if (!strcmp(session->type, TYPE_IMAGE)) {
+		if (session->descriptor &&
+			!descriptor_matches(session->descriptor, image)) {
+			DBG("%s: descriptor not the native image",
+							image->handle);
+			return G_OBEX_RSP_NOT_ACCEPTABLE;
+		}
+		return send_image(session, image);
+	}
+
+	return G_OBEX_RSP_BAD_REQUEST;
+}
+
+static void parse_get_headers(struct cover_art_session *session,
+							GObexPacket *req)
+{
+	GObexHeader *hdr;
+	const guint8 *type;
+	const char *handle;
+	gsize len;
+
+	hdr = g_obex_packet_get_header(req, G_OBEX_HDR_TYPE);
+	if (hdr && g_obex_header_get_bytes(hdr, &type, &len) && len > 0 &&
+						type[len - 1] == '\0') {
+		free(session->type);
+		session->type = strdup((const char *) type);
+	}
+
+	hdr = g_obex_packet_get_header(req, HDR_IMG_DESCRIPTOR);
+	if (hdr && g_obex_header_get_bytes(hdr, &type, &len) && len > 0) {
+		free(session->descriptor);
+		session->descriptor = strndup((const char *) type, len);
+	}
+
+	hdr = g_obex_packet_get_header(req, HDR_IMG_HANDLE);
+	if (hdr && g_obex_header_get_unicode(hdr, &handle)) {
+		free(session->handle);
+		session->handle = strdup(handle);
+	}
+}
+
+static void cmd_get(GObex *obex, GObexPacket *req, gpointer user_data)
+{
+	struct cover_art_session *session = user_data;
+	gboolean final;
+	uint8_t rsp;
+
+	if (!session->connected) {
+		g_obex_send_rsp(obex, G_OBEX_RSP_FORBIDDEN, NULL,
+							G_OBEX_HDR_INVALID);
+		return;
+	}
+
+	parse_get_headers(session, req);
+
+	/* Request headers continue in another packet */
+	g_obex_packet_get_operation(req, &final);
+	if (!final) {
+		g_obex_send_rsp(obex, G_OBEX_RSP_CONTINUE, NULL,
+							G_OBEX_HDR_INVALID);
+		return;
+	}
+
+	rsp = handle_get(session);
+	if (rsp == G_OBEX_RSP_SUCCESS)
+		return;
+
+	get_reset(session);
+	g_obex_send_rsp(obex, rsp, NULL, G_OBEX_HDR_INVALID);
+}
+
+static void cmd_connect(GObex *obex, GObexPacket *req, gpointer user_data)
+{
+	struct cover_art_session *session = user_data;
+	GObexHeader *hdr;
+	const guint8 *target;
+	gsize len;
+
+	hdr = g_obex_packet_get_header(req, G_OBEX_HDR_TARGET);
+	if (!hdr || !g_obex_header_get_bytes(hdr, &target, &len) ||
+				len != COVER_ART_UUID_LEN ||
+				memcmp(target, COVER_ART_UUID, len)) {
+		DBG("unsupported target");
+		g_obex_send_rsp(obex, G_OBEX_RSP_NOT_ACCEPTABLE, NULL,
+							G_OBEX_HDR_INVALID);
+		return;
+	}
+
+	DBG("connected");
+
+	session->connected = true;
+
+	g_obex_send_rsp(obex, G_OBEX_RSP_SUCCESS, NULL,
+				G_OBEX_HDR_WHO, COVER_ART_UUID,
+				(gsize) COVER_ART_UUID_LEN,
+				G_OBEX_HDR_INVALID);
+}
+
+static void cmd_disconnect(GObex *obex, GObexPacket *req,
+							gpointer user_data)
+{
+	struct cover_art_session *session = user_data;
+
+	DBG("");
+
+	session->connected = false;
+
+	g_obex_send_rsp(obex, G_OBEX_RSP_SUCCESS, NULL, G_OBEX_HDR_INVALID);
+}
+
+static void cmd_abort(GObex *obex, GObexPacket *req, gpointer user_data)
+{
+	struct cover_art_session *session = user_data;
+
+	get_reset(session);
+
+	g_obex_send_rsp(obex, G_OBEX_RSP_SUCCESS, NULL, G_OBEX_HDR_INVALID);
+}
+
+static void disconnect_cb(GObex *obex, GError *err, gpointer user_data)
+{
+	struct cover_art_session *session = user_data;
+
+	DBG("%s", err ? err->message : "");
+
+	queue_remove(session->ca->sessions, session);
+	session_free(session);
+}
+
+static void connect_cb(GIOChannel *io, GError *err, gpointer user_data)
+{
+	struct avrcp_cover_art *ca = user_data;
+	struct cover_art_session *session;
+	GError *gerr = NULL;
+	uint16_t imtu, omtu;
+	bdaddr_t dst;
+	char address[18];
+	GObex *obex;
+	struct btd_device *device;
+	struct btd_service *service;
+
+	if (err) {
+		error("Cover art: %s", err->message);
+		return;
+	}
+
+	if (!bt_io_get(io, &gerr, BT_IO_OPT_DEST_BDADDR, &dst,
+					BT_IO_OPT_IMTU, &imtu,
+					BT_IO_OPT_OMTU, &omtu,
+					BT_IO_OPT_INVALID)) {
+		error("Cover art: %s", gerr->message);
+		g_error_free(gerr);
+		goto drop;
+	}
+
+	ba2str(&dst, address);
+
+	device = btd_adapter_find_device(ca->adapter, &dst, BDADDR_BREDR);
+	if (!device) {
+		DBG("rejecting unknown device %s", address);
+		goto drop;
+	}
+
+	/* Cover art is part of the AVRCP connection: only a device whose
+	 * AVRCP control connection was accepted (and authorized) gets it.
+	 */
+	service = btd_device_get_service(device, AVRCP_REMOTE_UUID);
+	if (!service ||
+		btd_service_get_state(service) != BTD_SERVICE_STATE_CONNECTED) {
+		DBG("rejecting %s: no AVRCP connection", address);
+		goto drop;
+	}
+
+	obex = g_obex_new(io, G_OBEX_TRANSPORT_PACKET, imtu, omtu);
+	if (!obex)
+		goto drop;
+
+	DBG("%s imtu %u omtu %u", address, imtu, omtu);
+
+	session = new0(struct cover_art_session, 1);
+	session->ca = ca;
+	session->io = g_io_channel_ref(io);
+	session->obex = obex;
+	session->fd = -1;
+	bacpy(&session->dst, &dst);
+
+	g_obex_set_disconnect_function(obex, disconnect_cb, session);
+	g_obex_add_request_function(obex, G_OBEX_OP_CONNECT, cmd_connect,
+								session);
+	g_obex_add_request_function(obex, G_OBEX_OP_DISCONNECT,
+						cmd_disconnect, session);
+	g_obex_add_request_function(obex, G_OBEX_OP_GET, cmd_get, session);
+	g_obex_add_request_function(obex, G_OBEX_OP_ABORT, cmd_abort,
+								session);
+
+	queue_push_tail(ca->sessions, session);
+
+	return;
+
+drop:
+	g_io_channel_shutdown(io, TRUE, NULL);
+}
+
+struct avrcp_cover_art *avrcp_cover_art_new(struct btd_adapter *adapter)
+{
+	struct avrcp_cover_art *ca;
+	GError *err = NULL;
+
+	ca = new0(struct avrcp_cover_art, 1);
+
+	ca->io = bt_io_listen(connect_cb, NULL, ca, NULL, &err,
+				BT_IO_OPT_SOURCE_BDADDR,
+				btd_adapter_get_address(adapter),
+				BT_IO_OPT_PSM, 0,
+				BT_IO_OPT_MODE, BT_IO_MODE_ERTM,
+				BT_IO_OPT_IMTU, COVER_ART_MTU,
+				BT_IO_OPT_SEC_LEVEL, BT_IO_SEC_MEDIUM,
+				BT_IO_OPT_INVALID);
+	if (!ca->io) {
+		error("Cover art: %s", err->message);
+		g_error_free(err);
+		free(ca);
+		return NULL;
+	}
+
+	if (!bt_io_get(ca->io, &err, BT_IO_OPT_PSM, &ca->psm,
+						BT_IO_OPT_INVALID)) {
+		error("Cover art: %s", err->message);
+		g_error_free(err);
+		g_io_channel_shutdown(ca->io, TRUE, NULL);
+		g_io_channel_unref(ca->io);
+		free(ca);
+		return NULL;
+	}
+
+	ca->adapter = btd_adapter_ref(adapter);
+	ca->sessions = queue_new();
+	ca->images = queue_new();
+	ca->next_handle = 1;
+
+	DBG("listening on PSM 0x%04x", ca->psm);
+
+	return ca;
+}
+
+void avrcp_cover_art_free(struct avrcp_cover_art *ca)
+{
+	if (!ca)
+		return;
+
+	queue_destroy(ca->sessions, session_free);
+	queue_destroy(ca->images, image_free);
+
+	g_io_channel_shutdown(ca->io, TRUE, NULL);
+	g_io_channel_unref(ca->io);
+
+	btd_adapter_unref(ca->adapter);
+	free(ca);
+}
diff --git a/profiles/audio/avrcp-cover-art.h b/profiles/audio/avrcp-cover-art.h
new file mode 100644
index 000000000..b135ea291
--- /dev/null
+++ b/profiles/audio/avrcp-cover-art.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ *
+ *  BlueZ - Bluetooth protocol stack for Linux
+ *
+ *  Copyright (C) 2026  Asbjørn Enge
+ *
+ */
+
+struct avrcp_cover_art;
+
+struct avrcp_cover_art *avrcp_cover_art_new(struct btd_adapter *adapter);
+void avrcp_cover_art_free(struct avrcp_cover_art *ca);
+
+uint16_t avrcp_cover_art_get_psm(struct avrcp_cover_art *ca);
+const char *avrcp_cover_art_get_handle(struct avrcp_cover_art *ca,
+							const char *path);
+bool avrcp_cover_art_is_connected(struct avrcp_cover_art *ca,
+						const bdaddr_t *dst);
-- 
2.53.0

