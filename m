Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.15.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520487;
	b=U4VDMMGRaTypeh4hzMZjv/DL8JRQ2UK2EbUic6gCbl7qUFUrcW+oHyCDbXbDeObyujie
	 ss3D8yqi/eLJ9bnJlLI5F4kPxseuFhLAvcPZpTTjviAbBfW4d16dIR4YW3VQYUg8JQJcG
	 7+KD852pk/PvZAuhpNLYyTY5xTdK/CpOTHwYLlmGKwE1x04deoUtQPMsRNoul8B5ILF/Z
	 TB6FJlk7e+KMiSODRQXejfbikpk4xU5zqkepni/hoU02PXzdgYI7Cf9wZQoseS2pHf9iN
	 EM5WIZOmL8XXLnRgutBJ4R4iLcw56puKnRjA8lNr3UlXxhceYa7E8Cvf0bF9OkFtnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520487;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Postmaster-Msgtype:
	 X-Mailru-Msgtype:Feedback-Id:Date:Message-Id:From:To:Cc:Subject:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xmoV8DBvALYHR9uUHAXNU0H0IM/GOYexm8u7fQhLYA0=;
	b=02I3cVYkhM44hQXrZmyfwz4XBmDeYNeK5w3u4TAu4QkSC2VcXoE06xpxEmeajs+a+odo
	 c3cdi1pSWARJIrXdoskaMqzZ8hfA01eLlBmdaJJ2XEYx91DiP85YA46srPb/02hiZUJWN
	 u2ocIwaL8Wn/7qhnzoJHGUFmOZBDU/23Jd98cV+3ytM2Kw2pF3+L1LC4jN97OvzoGxiyi
	 SVxoT5nU3FZzDuupYwpE/KU9/QpDxwiqajEE5LZMWPhwmvbTmN7XLDxSW8zRUusNuXEmT
	 plB0Nyov5IbZMnDR9MJXoSu93ihm04svZ6QUaS24jz5Xm8j9rbq3pRPN5ttLfVTjpAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=makunin.com;
	spf=pass smtp.mailfrom=postbox.yandexcloud.net;
	dkim=pass header.d=postbox.yandexcloud.net header.i=@postbox.yandexcloud.net header.a=rsa-sha256 header.s=sel header.b=X7XPmFY0;
	dkim=pass header.d=makunin.com header.i=@makunin.com header.a=rsa-sha256 header.s=egtfrsmifsvboologpu0-1 header.b=ChH7psne;
	arc=none smtp.remote-ip=31.44.15.27
Received: from g15-27.smtp-out.postbox.yandexcloud.net (g15-27.smtp-out.postbox.yandexcloud.net [31.44.15.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 085B8606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 05:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 085B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=makunin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=postbox.yandexcloud.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=postbox.yandexcloud.net header.i=@postbox.yandexcloud.net header.a=rsa-sha256 header.s=sel header.b=X7XPmFY0;
	dkim=pass (2048-bit key, unprotected) header.d=makunin.com header.i=@makunin.com header.a=rsa-sha256 header.s=egtfrsmifsvboologpu0-1 header.b=ChH7psne
DKIM-Signature: a=rsa-sha256; bh=xmoV8DBvALYHR9uUHAXNU0H0IM/GOYexm8u7fQhLYA0=;
 c=relaxed/relaxed; d=postbox.yandexcloud.net;
 h=From:Reply-To:Subject:Date:To:Cc:Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:List-Id:List-Help:List-Subscribe:List-Post:List-Owner:List-Archive:Content-Type:MIME-Version:Content-Transfer-Encoding:Message-ID:Feedback-Id:X-Mailru-Msgtype:List-Unsubscribe:List-Unsubscribe-Post;
 s=sel; t=1798520466; v=1;
 b=X7XPmFY0THqQZB6glBo/Uzv/Zmp+9QtCdz3D/JIHa9h2c7oUdihejNUaIEfBAXvAKcemN1yf
 NaRco3JD9miTj2Gmj+2HqQifpMsFi7eKrBh6r5mxIp4AvS7EydZUTFeCj5iQ/xmp1qCr0kxAxRP
 gB8ncFTD4IqFtOswTfR9GkYY=
DKIM-Signature: a=rsa-sha256; bh=xmoV8DBvALYHR9uUHAXNU0H0IM/GOYexm8u7fQhLYA0=;
 c=relaxed/relaxed; d=makunin.com;
 h=From:Reply-To:Subject:Date:To:Cc:Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:List-Id:List-Help:List-Subscribe:List-Post:List-Owner:List-Archive:Content-Type:MIME-Version:Content-Transfer-Encoding:Message-ID:Feedback-Id:X-Mailru-Msgtype:List-Unsubscribe:List-Unsubscribe-Post;
 s=egtfrsmifsvboologpu0-1; t=1798520466; v=1;
 b=ChH7psney/sqT5mwOlHxunIjEfkcWsegroCQf/qIdGL1SPm4BrlpGuFLmp7gWEXF8dtJ0Msn
 /siNbh8OkyEgXhJ4QfqA2tU/jcoD6o40KOGG2nphANsA6mE90HAnTfsiqiQ4MJPI+z5ExVtuMOT
 wZgmOXVRJ3DJcf/WJYVVrg+9EOZt78PLLk5oeXv7HPqXuA3Bdlc/WDY/qtviKvU8igWyE1B43XN
 ASfh8mvwT22tXzhJs34Ve8mOiMq8M6cOVY5lzyra6pCUi8YyiFsqONn+iglTvp7VyA9THau0PXL
 02X5uyZuzFYsBS/0dQ6f+FPQ9dCrhMNExXJlSEVFmEH9g==
X-Postmaster-Msgtype: egtfrsmifsvboologpu0
X-Mailru-Msgtype: egtfrsmifsvboologpu0
Feedback-Id: abc:egtfrsmifsvboologpu0:b1gas5bkmlsdae97a8g6:YCPostbox
Date: Tue, 29 Dec 2026 05:01:06 +0000
Message-Id: <DNWYAO9YDNIK.3PKW1CWNS799S@postbox.yandexcloud.net>
From: Aleksandr Makunin <aleksandr@makunin.com>
To: linux-bluetooth@vger.kernel.org
Cc: al3xandermakunin@icloud.com
Subject: [PATCH BlueZ 1/2] gobex: Fix crash on EOF in read_packet
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

g_io_channel_read_chars() only sets the error for G_IO_STATUS_ERROR, but
read_packet() dereferences it for any status other than
G_IO_STATUS_NORMAL, so obexd crashes if the transport reports EOF
without G_IO_HUP. The crash was seen right after the DISCONNECT response
from an iPhone:

  read_packet (err=0x7ffd77380398) at gobex/gobex.c:1312
      read_err = 0x0
      rbytes = 0
  incoming_data () at gobex/gobex.c:1364

Report EOF as a disconnection, as done for G_IO_HUP, and wait for more
data on G_IO_STATUS_AGAIN.

Fixes: a14e52b4712a ("gobex: Add packet transport support")
Closes: https://github.com/bluez/bluez/issues/2642
Assisted-by: Claude:claude-opus-5-6
---
 gobex/gobex.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/gobex/gobex.c b/gobex/gobex.c
index f0ad5ea32..6b1a4a064 100644
--- a/gobex/gobex.c
+++ b/gobex/gobex.c
@@ -1318,7 +1318,17 @@ static gboolean read_packet(GObex *obex, GError **err)
 
 	status = g_io_channel_read_chars(io, (char *) obex->rx_buf,
 					obex->rx_mtu, &rbytes, &read_err);
-	if (status != G_IO_STATUS_NORMAL) {
+	switch (status) {
+	case G_IO_STATUS_NORMAL:
+		break;
+	case G_IO_STATUS_AGAIN:
+		return TRUE;
+	case G_IO_STATUS_EOF:
+		g_set_error(err, G_OBEX_ERROR, G_OBEX_ERROR_DISCONNECTED,
+					"Transport got disconnected");
+		goto fail;
+	case G_IO_STATUS_ERROR:
+	default:
 		g_set_error(err, G_OBEX_ERROR, G_OBEX_ERROR_PARSE_ERROR,
 				"Unable to read data: %s", read_err->message);
 		g_error_free(read_err);
-- 
2.56.1

