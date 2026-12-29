Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.15.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520743;
	b=zK+sA8mFcWx0FW4uNCnrSLVSIqFnYsS0pzSN6qrI2aVLm3rGSohGE0v3fEDdMFuWGZ1x
	 ou4W/NZs1bl7kV6VKAw96tjuBHz0P5TvfxIzfFoCAemknkXfzOqVBtz9rxRN2p7ARigZL
	 VzTZFsj9oILuvU3Q1z8B1wmC6PhnLAGE7OnMNJLZxc2YQ1SgWsJ1Jp4eVQoAkHOQF4O0J
	 eK2ASluNwzPO3jxbZGns48adUJhl/uu0Y4NPx0AGRbPy+8DLi2UvpLFMicB9kvMHe1VoN
	 /twkj6GLNL7vDRGH5QZfZ2p7KlRPjR0EBv4PT/T4iP8ADCFC2MwGXbRWRVu5JY2OPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520743;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Postmaster-Msgtype:
	 X-Mailru-Msgtype:Feedback-Id:Date:Message-Id:From:To:Cc:Subject:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HvjK0Br9NirfnWNMmRpysmbxXu5XNATGCqc0MNdhi6I=;
	b=FKWa6/3IqICjHxHl9Nf7ayEk5uGAIl5I4EAJcI0Pk4YpFgjfDeblQ/FWcW7QMsp8nA6h
	 igXNSQjCCqHwouFSQwbo4zhE0FLUWnNBw3hxLmFTbejRzgGrF1hBfeYhbC+XFb/AqF7mV
	 TjGvTto0VtkkiT7K/BNBWOwBkQPj98nHcygg0M5VIxw8fruWo25XTo/lZU4k8rP7FBR0d
	 1Dr6ADQgjZtIZx2oTARN5X/pw3xq/UHH+EGs9mx9OlxLoClwKFZvlV3VE365TmTvtP/mj
	 sVt7GseVx/e7kFY2g8tQJaLa6JzlfaC3zq6aYLvje5atqSS/i1QyNztYFrF3GkgDH2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=makunin.com;
	spf=pass smtp.mailfrom=postbox.yandexcloud.net;
	dkim=pass header.d=postbox.yandexcloud.net header.i=@postbox.yandexcloud.net header.a=rsa-sha256 header.s=sel header.b=s2mZ64iz;
	dkim=pass header.d=makunin.com header.i=@makunin.com header.a=rsa-sha256 header.s=egtfrsmifsvboologpu0-1 header.b=bvIZ2oU4;
	arc=none smtp.remote-ip=31.44.15.27
Received: from g15-27.smtp-out.postbox.yandexcloud.net (g15-27.smtp-out.postbox.yandexcloud.net [31.44.15.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4511B606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 05:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4511B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=makunin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=postbox.yandexcloud.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=postbox.yandexcloud.net header.i=@postbox.yandexcloud.net header.a=rsa-sha256 header.s=sel header.b=s2mZ64iz;
	dkim=pass (2048-bit key, unprotected) header.d=makunin.com header.i=@makunin.com header.a=rsa-sha256 header.s=egtfrsmifsvboologpu0-1 header.b=bvIZ2oU4
DKIM-Signature: a=rsa-sha256; bh=HvjK0Br9NirfnWNMmRpysmbxXu5XNATGCqc0MNdhi6I=;
 c=relaxed/relaxed; d=postbox.yandexcloud.net;
 h=From:Reply-To:Subject:Date:To:Cc:Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:List-Id:List-Help:List-Subscribe:List-Post:List-Owner:List-Archive:Content-Type:MIME-Version:Content-Transfer-Encoding:Message-ID:Feedback-Id:X-Mailru-Msgtype:List-Unsubscribe:List-Unsubscribe-Post;
 s=sel; t=1798520737; v=1;
 b=s2mZ64izmN802Z5rqRXTlzNioslprxVLZYoPL/XmL3YiJQ1GfFTH6uMX1YoXS1Afj70HORl+
 T1eMtejFJhvUCg2n2JKz4DSdNYH984YUom04zhXxqISGji/WdMEJ/ThHyijEbQybAwTzo2x0xTx
 2G87TQ19P5Tp+X2WToDALXX4=
DKIM-Signature: a=rsa-sha256; bh=HvjK0Br9NirfnWNMmRpysmbxXu5XNATGCqc0MNdhi6I=;
 c=relaxed/relaxed; d=makunin.com;
 h=From:Reply-To:Subject:Date:To:Cc:Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:List-Id:List-Help:List-Subscribe:List-Post:List-Owner:List-Archive:Content-Type:MIME-Version:Content-Transfer-Encoding:Message-ID:Feedback-Id:X-Mailru-Msgtype:List-Unsubscribe:List-Unsubscribe-Post;
 s=egtfrsmifsvboologpu0-1; t=1798520737; v=1;
 b=bvIZ2oU4gkEC9NTBrOmLNWWMYQr4r7NzqL/E4ydSVGE9fKCGAX7l/6/jKnkT16tpwtOKgWxK
 0wDJzoQlt1MSudKEklirXCrpBhLI2IvBHyq4fAcwkcDv1F8ADAL/AR5OgtwGHXpKrUZ+3rNMPe7
 F7/LjJLPUgJVH1yuoXOc7dKQp4MnSe1awiZ6ErrXxMfIAxfTRepHDCEB+Lh5tUvURTO3gLYB0zp
 QBOFlODq70mn6PoD1627CDyDJgmyvsW7Mk9HIkJbXnSM5IUkIGCh8XPsuMuq+Wm6o7zQ/Vt0yPW
 UjpJM3yqQkRD1/1gJ1hBo2QedfETriMQwKhO7UAwJrYwg==
X-Postmaster-Msgtype: egtfrsmifsvboologpu0
X-Mailru-Msgtype: egtfrsmifsvboologpu0
Feedback-Id: abc:egtfrsmifsvboologpu0:b1gas5bkmlsdae97a8g6:YCPostbox
Date: Tue, 29 Dec 2026 05:05:37 +0000
Message-Id: <DNWYE4M7GF46.P6EA6M3DPINN@postbox.yandexcloud.net>
From: Aleksandr Makunin <aleksandr@makunin.com>
To: linux-bluetooth@vger.kernel.org
Cc: al3xandermakunin@icloud.com
Subject: [PATCH BlueZ 2/2] unit/test-gobex: Add packet transport EOF test
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DNWYAO9YDNIK.3PKW1CWNS799S@postbox.yandexcloud.net>
References: <DNWYAO9YDNIK.3PKW1CWNS799S@postbox.yandexcloud.net>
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

Check that an empty packet, which is read as EOF without G_IO_HUP, is
reported as a disconnection.

Assisted-by: Claude:claude-opus-5-6
---
 unit/test-gobex.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/unit/test-gobex.c b/unit/test-gobex.c
index 122bf4278..724a6f4f9 100644
--- a/unit/test-gobex.c
+++ b/unit/test-gobex.c
@@ -820,6 +820,40 @@ static void test_disconnect(void)
 	mainloop = NULL;
 }
 
+static void test_disconnect_eof_pkt(void)
+{
+	struct test_data d;
+	GObex *obex;
+	GIOChannel *io;
+	ssize_t ret;
+
+	create_endpoints(&obex, &io, SOCK_SEQPACKET);
+
+	d.err = NULL;
+	g_obex_set_disconnect_function(obex, disconn_ev, &d.err);
+
+	d.timer_id = g_timeout_add_seconds(1, timeout, &d);
+
+	mainloop = g_main_loop_new(NULL, FALSE);
+
+	/* An empty packet is read as EOF without G_IO_HUP being set */
+	ret = send(g_io_channel_unix_get_fd(io), "", 0, 0);
+	g_assert_cmpint(ret, ==, 0);
+
+	g_main_loop_run(mainloop);
+
+	g_assert_no_error(d.err);
+
+	if (d.timer_id > 0)
+		g_source_remove(d.timer_id);
+
+	g_io_channel_unref(io);
+	g_obex_unref(obex);
+
+	g_main_loop_unref(mainloop);
+	mainloop = NULL;
+}
+
 static void test_ref_unref(void)
 {
 	GObex *obex;
@@ -1299,6 +1333,8 @@ int main(int argc, char *argv[])
 	g_test_add_func("/gobex/ref_unref", test_ref_unref);
 
 	g_test_add_func("/gobex/test_disconnect", test_disconnect);
+	g_test_add_func("/gobex/test_disconnect_eof_pkt",
+						test_disconnect_eof_pkt);
 
 	g_test_add_func("/gobex/test_recv_connect_stream",
 						test_recv_connect_stream);
-- 
2.56.1

