Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849457;
	b=b7300u4z009z9dRkjW0duDzSiEBlJ1WQKhBtRoUTW770VV6tVxbhyynATJnKTiMIGJvw
	 Pgcf0j0Bhkz19lqGgOaEUWjaTDE6AX7Vp7vGPIkYAMDeRAoXEudKQhOL3lpVNUopeHvAP
	 spMPdg6Y64EoN+ggXkc10tsdnZDU53ARmpeaMnMeMtLkdixjF/BTdd6W9JvTuCRx0qnnj
	 JOuRlfmtVsFRWK+l2sHiRJ7sk6tSjCfyD23t12rNPAZYJeyx3cGw0wjDBvMTjjDwEW0Yc
	 z2vBDoVW7U+AWX7ejTyvfXTE0S3NHzF+HZRogUcyrKWgQIZW2dM+LJC2Jk0P6q+4FcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
	b=LZuzIL2Ldk+42urkc+Qg5FvwHUDR33fe1YT/tlbvHvGj0/cJtkUOZPy7ILtzpc5Kxxy5
	 dybC8KAaPo+X9SpsQUyQAJ/KaVDTsqBZiU7xjxE0g1hFWcjgYkVkJLgLnvmraLrKAoIjh
	 c1oin4ZsUMyolWzSyGiwTIG096hWqN/eZd0F6TVHfiTQ134Ne9VY4y7qpEQDchlawilDg
	 gUb/r+mZmQklegEeL/mdxyaWE/ensuZIPOZsbKg+w/vdU7T15mk/eXU/In1weOJbac+PU
	 6rWQXaeKhTZlFvGH/O+MMDmgcWjcxRFjwr4sHPct0TTWaXHoaZVfPBKVpEcGqxYoUWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pp1Almuj;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA0C606A33B
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA0C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pp1Almuj
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7d2b25786d9so739095137.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849455; x=1797454255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
        b=pp1AlmujeaoNt8vdIDjHxp2AumSs+OYazvYSXnlL4fOJZS2ofNyXXPNS1hM1z4/LkY
         /VyWrHZFzL7hP3QMKhXZBXh/7UxV2E+Q3onzscq/wKfutSsnFL6E3/lp7f/bySSt04Ac
         WPMAua0maUlzK+5RSLpJ5J0v16NzJ7SzENEDCtC9b2oZedL+RvMUaMQaR3mS8vfnNZp1
         9HQ1N9q35XgeLcB5ZOtZoGS6NrIQK5a469ksLG3z1D9cfsHYAO9NUUnKfEDfKgyG2ccu
         bV3bjZtDkkEsM1sVky1EaNfLDrwG91n0D2crNUxu8cQE8qIInJjeZKliiAl4q5iAjAgl
         sYNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849455; x=1797454255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
        b=dWCUTNdgak8HTMlT3LJxJCgzCoOUdFofVVjxhgK789RmKXk5Jp88L7MGnxc8YNl0SO
         9+qlLrYnWs812mNQ70oDkFq6YXk6oVkNNS7yCp9axvN6cpvZAIKSL1ogRArs3nubiN/l
         HUKKeWmKdt6WtNchNbA2JXKmyWW2w9OxaNvhegfDlxfu/bQBJqEehcvt+H2EdmY7f3lU
         ufsEmVwCdB7LoHrIu2hiTw20NZH4oulSM6uPU5sE+ES79GePqA0EvnL2yTh8QDfavooI
         Q+0joC3yxs++PlJetZMsnweu8CS7kB7nV3SeEeyUkfYXAC9maMRCe5EcT9oNul1mlAmr
         OH1w==
X-Gm-Message-State: AB4q+uH3JQ9mUlMsBHwuk0K2Cu6pEquZyRAF6tQKBbWltMWwCYbrRjie
	EUyt8bMdJyuW4wi+ST5qoXRNSQ0n3QuRyxk1YE0RCZW7n6MJjUSLn8MAxQrkaQ==
X-Gm-Gg: AZFdTZcdungrIHiXPbbR1c28/VF1ybaxDFBIryjsd71XbYapWhISOgys0LeD7aBElWU
	1GwBsaouPaSGh/b+CnVkGzmbpY+3381NnaAUmSC+0H+49DTOK0w/ZvxR6xVQoqGnVJJdoSD2NmM
	2LXAVX9E/JiXaekD5rbcdPprIQSGc0yMAgJzzbftzSMf23Uqd6MQocrI/Gvn3aWH+akSML9KaUT
	sP7CSuDhnt8VsN2BH5XhpIzsbOhGIHrH0+2DAd2vCGgiSBuIt9diK6TsxIMulyCxAPZwSgkRtmz
	1gnkJ2AvAAZj3JuiqA61kQp/1vBTJLc0U+sjSK2XqjPiE8lnyvgnqwc23vwY5JGVa5S22KVnAfi
	ojEvGrstLSHFYLqWatmngMURVjZolt0PdvZFGRN3wwyz40+qFMEEC0OWMKMoiBHKu7KJ3FimkUR
	tiYErFBr89LWEvlpseaY9q/6Jm3Ajk/6TuBVJP9UgeqAZEuQvAptp/+uaRkbkqY6+Y2MrNhTh7N
	BwO+90Kbdkht7rJDMWGm5SQ7/bT6FeI0P2CUJqCcxmepANIVoJct/zGZkRaUcBLlFs8l0VNOaeJ
	Ag1A9A9AjdRFVuOO3YKwrWl37OzrWauokdgdzeSho8SjwYxig63Vao1G6W7c5fNwlQxULtrLbF+
	eJIQhTJKwjqKZc/SVNXdh8VgFkRG/94GD8WgR6rDTRarYHsldFvcPM84=
X-Received: by 2002:a05:6102:419e:b0:7d0:6cf3:d8f0 with SMTP id ada2fe7eead31-7db48fbc7cemr1825938137.18.1796849455643;
        Wed, 09 Dec 2026 12:50:55 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.54
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:55 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 08/17] gobex: Fix crash when the transport cannot take more data
Date: Wed,  9 Dec 2026 15:50:28 -0500
Message-ID: <20261209205037.3312681-9-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205037.3312681-1-luiz.dentz@gmail.com>
References: <20261209205037.3312681-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

When the socket buffer is full, g_io_channel_write_chars returns
G_IO_STATUS_AGAIN without setting an error, which write_stream treated
as a failure. write_data then called the response callback of the
pending request with neither an error nor a response, crashing
transfer_response, e.g. when pushing a large file over OPP:

  g_obex_packet_get_operation (pkt=0x0) at gobex/gobex-packet.c:77
  transfer_response (rsp=0x0) at gobex/gobex-transfer.c:199
  write_data at gobex/gobex.c:501

Keep the remaining data queued until the channel is writable again
instead, set an error for a short write of a packet based transport,
and clear the pending request before freeing it on failure.

Fixes: 7e7d826aa1db ("gobex: Print error if data cannot be written")
Assisted-by: OpenCode:claude-opus-5.5
---
 gobex/gobex.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/gobex/gobex.c b/gobex/gobex.c
index 10a438391eae..f0ad5ea32c32 100644
--- a/gobex/gobex.c
+++ b/gobex/gobex.c
@@ -263,7 +263,7 @@ static gboolean write_stream(GObex *obex, GError **err)
 	buf = (char *) &obex->tx_buf[obex->tx_sent];
 	status = g_io_channel_write_chars(obex->io, buf, obex->tx_data,
 							&bytes_written, err);
-	if (status != G_IO_STATUS_NORMAL)
+	if (status != G_IO_STATUS_NORMAL && status != G_IO_STATUS_AGAIN)
 		return FALSE;
 
 	g_obex_dump(G_OBEX_DEBUG_DATA, "<", buf, bytes_written);
@@ -283,11 +283,18 @@ static gboolean write_packet(GObex *obex, GError **err)
 	buf = (char *) &obex->tx_buf[obex->tx_sent];
 	status = g_io_channel_write_chars(obex->io, buf, obex->tx_data,
 							&bytes_written, err);
-	if (status != G_IO_STATUS_NORMAL)
+	if (status == G_IO_STATUS_AGAIN && !bytes_written)
+		return TRUE;
+
+	if (status != G_IO_STATUS_NORMAL && status != G_IO_STATUS_AGAIN)
 		return FALSE;
 
-	if (bytes_written != obex->tx_data)
+	if (bytes_written != obex->tx_data) {
+		g_set_error(err, G_OBEX_ERROR, G_OBEX_ERROR_FAILED,
+					"Short write: %zu of %zu bytes",
+					bytes_written, obex->tx_data);
 		return FALSE;
+	}
 
 	g_obex_dump(G_OBEX_DEBUG_DATA, "<", buf, bytes_written);
 
@@ -497,6 +504,9 @@ encode:
 		g_obex_debug(G_OBEX_DEBUG_ERROR, "%s", err->message);
 
 		if (p) {
+			if (obex->pending_req == p)
+				obex->pending_req = NULL;
+
 			if (p->rsp_func)
 				p->rsp_func(obex, err, NULL, p->rsp_data);
 
-- 
2.56.1

