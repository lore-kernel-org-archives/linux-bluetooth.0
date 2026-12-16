Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428313;
	b=O6gthkKx2tXp2DcYA1c1VL4DJlI1bVEc0sa/AZPdtkJyc44RNGf/xixug2iJpH4mAeW1
	 Y62G4nEh95dALMCzq41UECpBJsvhiw+pcEvuAWAXVUxmJO+tH2rdvU5Pwas9bWm1OcZjf
	 IdlTU4fMcAuJc7bNz7p2f6j4XjTzrWtLfwwE54AvLEdAsTrFMFz7LbEqJpGUvKTvl4wgF
	 7ml/gXghQ+Cbd9Fn1RxeeEgb8Iyj4TtmZS9hrOOTrSlgiZIc1aBK5PIskgRc8Jlkpbs1L
	 GjZiFidAnwh/+SP2p2aqf5b94VkIKCdU9M3YG0wLlCwiNstpCngXk3CdGQabI2Jgr0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MDkQEa4HFNyUd+JWEOcXek21lXdIr3esXxXj1gpwT40=;
	b=W6j7/WRcIDzmbTE0+gn4RuQJz2AyaSxiqv3TQihYMQGaNJxxgsbbfLJSIKH/UEEGt4cX
	 k783eU61AHpOQA66HxjlMV9thB4eR/plMdJzBB63oJjk7DVOclCZaiqBtGfjqsr9FDWk+
	 2xfKB0wCsyMuN19zaCD6Ybn/81FJkWwzLjAhydteen1SHSL3vlcFCwmdY6cpzZiypAyAg
	 Au7BWWHYk7kFtl8kF9WzpAP2Hco9cCIC98QLISmdJhqzNGcrDAyfHyB5v5lHsnuStXPhs
	 0WD8n77xQNxNPdvgEzqdhxI32enIZwpX0Giwjr8CvPZgrfTjg0bD1rv8LVnrxtvs63Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=Vxl0iMEi;
	arc=none smtp.remote-ip=209.85.167.65
Received: from mail-lf1-f65.google.com (mail-lf1-f65.google.com [209.85.167.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BD3606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63BD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=Vxl0iMEi
Received: by mail-lf1-f65.google.com with SMTP id 2adb3069b0e04-5c37939f91fso25139e87.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797428310; x=1798033110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDkQEa4HFNyUd+JWEOcXek21lXdIr3esXxXj1gpwT40=;
        b=Vxl0iMEiXirOZFB0Q/D4SFDApo6HsOE0tqEp6oMe8fgMHXyUpkFwXuHzAOGRGEKhk4
         mhN9j9nwtSqpPj43Jt0bF6gxD1qeuYInU5eqA6XpH9/Op7LqXIwS4ldsbl8ZzxIA/x9x
         3k2r1qKBYfYOgrugiHAYKFE9UMg8k5EVzQlgY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428310; x=1798033110;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDkQEa4HFNyUd+JWEOcXek21lXdIr3esXxXj1gpwT40=;
        b=qs8nE/PWfK/phK+aG20Wf57bTSfv5XBAN7QDZ+hGMJy0KD20OIbe25TGh+3PJGSSIS
         zkXB7bNpMqfxm9JqfQkLWCVqBx43n/h7Kb5zsj6PVau43m1fbJZxPCL7eyf2g39jA/BR
         dKwvEYB/R7As60wm/s2ejuz/TXBJ6kS15uH7YQ66fRqP41DV2ysOEu9cFCxF48BgKed+
         uiFdDxhQp+DtOEEzdEKGbCmKpcR725+tig3WhrWi6spyBTYmlBs822EA2CqvsvIwq9m2
         3NgRFdpRg4W452SXEEPQOGCp/ZLjOzrhTOB8rXF5fW8OnZ8l2moAuOfT9vb2bufKrgMY
         E6Cw==
X-Gm-Message-State: AB4q+uHHxNj5LkQ1SrktiZ0wO7pwrtx6G9ir9ymUNUkE35ACLTjtwOdB
	ZMGkbFQOl4Z3TCdZk5hKOqVoh04YrHzbGVw+Q/gLKC1Z9PdASlkPSM7i4+ml7pmZVrhLn/2gu37
	9PRIVmjqnmsyA
X-Gm-Gg: AZFdTZfVuIFg0zqivI8QB4KW6iGotIZpBicJcYSD+AgrYPyEMdSH0efYpUnJswynTeT
	6AUUfDcxNk7OnI9/6FdQwSCDoOw+vmngmCgUOxzfZuNBJ9fS3KKm8+OR9a+Ah0GAOuINW3BgXTM
	JebHSqV5lczK+VdDhrtJwjz793D35SwwN/wGAeBnom3WfHM/dFthbIqVJ+tJJ5qhBEubDvSBWB7
	S1OgezNId27+K4kCkqolyfZoyEvJ6X+22VQk4YQbtLkgmm5eGgURV4c3j5SFQWW1Ob/lxkZ9vrh
	ErrrYXTfbU4hRAGnNwdio9mcVxNLQIkyfNTxAIYqinvIDbJBt+kk/FGfZeeNVIPI/sn6MgWbH+h
	HF26wYe3T6+e7hACpiZ+db4Jz9zvI1N0YTuAYo3Tfs+DtKA5V6bm++36vzkA/UJP+Ev6ORyjR5Q
	oCf5idVAuTOtU5xoCNlXEXh7/94eGu7+usXDTQkwehTB4dPIir9WZhdjf6Qsz4rD0gFRPyGh0Xn
	iVm3MYBEeTUiLp3PKYPeFNxIvI5offC9jTvQleP1DIp+hgmjd2nCiapOWm1dHTJkHalkpWPswbA
	vbXCwXl/kxG7Tp8D8WP+LEK0TkpSxljxWl95hKV4Il1ldiMm3gYtpdlflk1zLaB9sC3Rp6F2hLb
	UjydaKdJJAlZu5EnaHkUjcIVlK3s7WAGt5gDYKxZfa6Uf4CAN227G3QE=
X-Received: by 2002:a05:6512:65c4:10b0:5c3:9d37:7fbc with SMTP id 2adb3069b0e04-5c555586dc6mr993e87.23.1797428310295;
        Wed, 16 Dec 2026 05:38:30 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5402723f6sm1219368e87.3.2026.12.16.05.38.29
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:29 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ 3/5] avrcp: Add Cover Art responder
Date: Wed, 16 Dec 2026 14:38:24 +0100
Message-ID: <20261216133826.4013638-4-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216133826.4013638-1-asbjorn@hanafjedle.net>
References: <20261216133826.4013638-1-asbjorn@hanafjedle.net>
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

Image variants are not generated: the native image is also served as
the thumbnail. gobex is now built into bluetoothd for this.

Assisted-by: Claude:claude-opus-5-5
---
 Makefile.plugins                 |   5 +-
 profiles/audio/avrcp-cover-art.c | 675 +++++++++++++++++++++++++++++++
 profiles/audio/avrcp-cover-art.h |  19 +
 3 files changed, 698 insertions(+), 1 deletion(-)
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
index 000000000..28df873c4
--- /dev/null
+++ b/profiles/audio/avrcp-cover-art.c
@@ -0,0 +1,675 @@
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
+
+#include "btio/btio.h"
+#include "gobex/gobex.h"
+
+#include "src/adapter.h"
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
+	if (image->width && image->height)
+		g_string_append_printf(xml, "<native encoding=\"JPEG\" "
+					"pixel=\"%u*%u\" size=\"%llu\"/>\n",
+					image->width, image->height,
+					(unsigned long long) image->size);
+	else
+		g_string_append_printf(xml, "<native encoding=\"JPEG\" "
+					"pixel=\"%u*%u\" size=\"%llu\"/>\n",
+					THUMBNAIL_PIXELS, THUMBNAIL_PIXELS,
+					(unsigned long long) image->size);
+
+	if (image->width != THUMBNAIL_PIXELS ||
+					image->height != THUMBNAIL_PIXELS)
+		g_string_append_printf(xml, "<variant encoding=\"JPEG\" "
+					"pixel=\"%u*%u\"/>\n",
+					THUMBNAIL_PIXELS, THUMBNAIL_PIXELS);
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
+/*
+ * Image variants are not generated: the native JPEG is served both as
+ * the image and as its linked thumbnail.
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
+	if (!strcmp(session->type, TYPE_IMAGE) ||
+				!strcmp(session->type, TYPE_THUMBNAIL))
+		return send_image(session, image);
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
+	if (!btd_adapter_find_device(ca->adapter, &dst, BDADDR_BREDR)) {
+		DBG("rejecting unknown device %s", address);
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

