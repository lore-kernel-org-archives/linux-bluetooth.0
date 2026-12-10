Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921422;
	b=eXLqjgCajSlWTCbAfNMISil3CpVrkS9DvML9H8ASGteSzMXU7QTq8SC3Ox/e2MWX+sQR
	 wfcfzW5WwELwKVpSgjESYUZOB+svKLEhWSu07porLIwPH8h2hZ1jCrZRn6eOAJP2ayOEF
	 9nXAjtUFJb0z80J25bZRZTdJRuzqGne5w4BXAqbMMgLbFxiv6HLVrgapRah9HtrFE10j1
	 +dZ4001Op7z5g5ZAN3MyJ9TWGq9i0CCXlSbQcrGPdBct1OiCnm80Iv61QfV9MBC3LVr/6
	 gD+2SqNHcXI907zG9o6CkFo/qielWEYSPjTpTCn1KnTmInqot7WLBs0DucivfivIpkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
	b=D+0Bnen30ntmMeeGoi5no8Q9PXyAmhVKZdwVKmOO0bcUJXyko8iNoVyOGYUXZwi+XsGe
	 YFYs3QUvF+vtFHhT2wnZKY7rCExcjdzbnUeJEwl1PdOKunO8i0eF7Yt5Take1LFipPDVd
	 dULoi4IIu1TgBXzXtiJ5ACozWMtgpS5c+wUJoARF3RGkBD84mDzdoQOlIPQgjBgc5TscB
	 CDW7aOEmhG/51HRjYsYndnd0+y9cwvIM0zRCer5+xOvgf6NnL3G43fzJLKTgYyqTM8bZ5
	 qDpSJVA6Kota1sAxNx0r6gp+XCyFwluqCk6v3ZwqQpO4G8eJm9EWcdhI1fLu3wlN5sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJSTsGFP;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE208606A32E
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE208606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJSTsGFP
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99e0db26c4bso246762241.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921421; x=1797526221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
        b=aJSTsGFPSr6DyfQURQVEyhw68It5gMyHLlVNAM5qMD/q2CzmCOxsmSkq5X+o2/eJPZ
         EDzfGLS6Nujpyq1A+4kqJEpJcsw7TE2vCd7l0FBzNAIGnZJuM1okq75fWkI0TnauW8m5
         WyziwpXG7Xj834kFP8oD2vfhjCwFhDYimyX3dEOGJMwngtw4PokdLU990+ekH6FK1GOO
         I1k/CpsphPOIEnsUZwuKpdhq8Z79QzIpK8vMWHfRVnzORx0ZBye7RMh6MBU2/Drwvhze
         Tm1CYTKFOAT1NrkzvnzbIO90wGPz7b7qwrGjlGblNXoHL3HBNPy1+U/ZZkWtN+iGdbrl
         eWUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921421; x=1797526221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
        b=KRVc4xMnHHr05Ko6Z0LkEzGHPTcT1PGoOIaa7TkDDujQQxQlVm8gJH7Zl9xa9dHVIm
         KYR3KftTh8j3KQgaAVhfNxoIGhAYimjsDRb2PnFMi3W+TB4ZFlW9/rbmgaFmrLdd97J2
         3SkeA8xq5HlkPpmNhzIek9YL0cm5ERlwrFGA2lUGsyhh+L+sv+oTlA9y2AiApwwPn5EE
         0zj+wKj9V83TqoJygQIYHbxgM2bGc/vrWEJwBoMKlvjhdZHPlNhkzbxS405K/ZY2YyFt
         3EL1OM1NyirJ1FKFKyV3bLeeirFlHXL0ASvPVDWH2l+5utO4NkZtJ8FXeMOQCJ+FSPEB
         uE2Q==
X-Gm-Message-State: AB4q+uFNnslU9p943lTz+vnMD+aA2h5wTKuV7ArniMy2DerZFkLK6Sis
	mdHCPiCLQV1plQyycMR9x+2n++0PdwWcqptpuveSca9WC2phSsgcMG10thwGBY7Y
X-Gm-Gg: AZFdTZd2ti3w5KIKy/r5AnGGHj/Bl2SDDLmRCVCLLjUtSCS1749QRang4FwQftm5mud
	+DBk6kU0pcRWYHy9ucr6d8HJ7Ioa+Sk5uXVufdgizJk9bfFCcd3xOVFvh23PMfLhaGJgpFL/4Qc
	cWUzyrDcVJmiMvt+edxU79QphZdw7L0civmPF4Fm/h07fVn3nWQG07kn/R+hGrnvfvZf215tbrA
	Mz6QVGdQD5S5c1joYLZm7D+40EQZDZKw8rSUaZgp+Om45TTNWxv8a8IHXFQ6I0e6ZOXhqJvkHhz
	1BryuL1zq24QzFLxKk9VCpDpUPIri5v6JnLMPlpcK70CvOW6DHu+7zxQXEdCms7dLB9w9718teK
	O1ZjPtZ4z+pn1ANGe4bzPuHcI5qVQSKVpVtwbZwluOCbj0lza9kvgDnHDVFFEaFty/wMGCdq85L
	V95SBD/N9DcXfirisrv/v1x+cCVzoCYpDKcH340rQ9/LzdigNRKBKrjP1ElKnwT2KSspc+vtoWQ
	tPeZkDUiW5cb1sLTDD8fjUvSiQ9/u/GanJWb91Rdjxt1aNgU8FhukmYn9WNaYhVZiuuo2s9uVxZ
	WpNkOryFwRQRSX/59wxoyzrEztiOY3q+WOKMPs4pRd/16Eq01C0v7zLWc/SpHUVTlN5iQgqZAaq
	ZZbIZMI0OrzTTR1wpbghU3HJAy47tzIpvAZlw07NSSqUXFmz21ILpAVY=
X-Received: by 2002:a05:6102:5241:b0:7db:21f1:67bd with SMTP id ada2fe7eead31-7db48fc1cf6mr3167441137.36.1796921420808;
        Thu, 10 Dec 2026 08:50:20 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.20
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:20 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 08/39] gobex: Fix crash when the transport cannot take more data
Date: Thu, 10 Dec 2026 11:49:32 -0500
Message-ID: <20261210165003.3579200-9-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

