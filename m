Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005880;
	b=q8teefiNL4qiddLyQY7/Nc3ASU2byhlQ8ux+gxLAooUSSVwEHB+BUU7Qblitml9crz+L
	 dtTX9lsR9O2xTohCCXbro4byqee0oew8HQDNTOeJaMHIgEGi42C0UoMdQsyA9XdtBuPGy
	 DRSPcO61HRQ+1WBjceIhskVxgz++CxkXTG+jP2VtdC88oPtlay1T0TS47TBLxaCYFxR/Q
	 +bse4xz9Ja2EeXIye9izIJEiZhPxBMYlCUKiAZ0A0WcpLngMdAT6kQHSmohVxDnaevac3
	 e8GE0Pjsip7L4Zr6G7pek8aOJZWrqoTRf8neBWrQxIqC51V/nIHPJ/1B9lcGRg7L9wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
	b=Buals0tHlBCwTU7HFkrM0qA8j8iMXrum4PkAwxKwQCNcAIVPims/oL1bbqo8h/rAjHt/
	 QxAh283AGQ/LGu3GFxpH2mMmkQJlWpLn/UECg0/ql/AqiONaOjC32J9gBCiSw+w/o0hnA
	 ZcGHQN7lbjpC74gvzu+Ro6W7MZamcRU50Vdz+umecmZtKi60IcydlNefZO0XoZunE+XDm
	 vpKZzmmLenlUZNADkUy+xONzn6b4rBQb7foD3hO7M75taHxJktUGWtWy+3xMsqGfC90p7
	 nrSEHTBG9FnYh1lyQQel8nmq3o6t9ctLyXp5uXB9IM1XfxOS93JSNKJUsbyZ16AioBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoYd3Hvm;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68361606A335
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68361606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoYd3Hvm
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so294979241.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005879; x=1797610679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
        b=qoYd3HvmwH1odw8UJ3hstps6CPr0+kzdRasxCHw7aT40OiYBspyLmiscU5RJQO7oME
         royj09nzxE1pvMHyrWr7NjnABkBOSS4HbLImst6Yr3+W3bsrHNeY5eyaGYsqGIeBHSlq
         NEvyEKli4AbyG3WB2Fovw/RqEl6rlUkkEZHQos6NqZQc1dhC89v8TeAMmER95tUSktQg
         K/ELj/AAZRjZ5DoHipOM2IC7fKt287Gdr5xBWWK+byf/CAYFwFiDZgPNSUXwC10MJrJJ
         zZHGEZGcXync6waRsUEx8wH1hmgBgAeU0wyfwZuCGPg2jWR8LiUt8jUs07mKpPrFDu72
         7G1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005879; x=1797610679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rgPo1hPzDQlPgd7T+GeA09ue1lnq5bG03Qg6nTfVez8=;
        b=A6+RtxCXtaOzqMbuec8WM6pehgX/X/o2JotbxywQbY2FSBB/fkjKVSsR4A5jmQtdtr
         8pqCgBFnVRULDqsD60SrVlAXgvYXcTHLYMJiti/EQpeeaDX0f23m7Irv6tiQdaJNgUeX
         Zisn/M5huuArjbomUttCngNQGecEGxLg5gzlrvZMRvP9XlXIw/1h4tg20EsZuZNwTLud
         GcSnkMtlilPtrryYMACaBDfQJWISun+TEd+mPyulMUDuoa8PlP4caTKDBRudZMdWiCHQ
         V/UTnOQ5cSaVyAaph6y7gqQxllc9keoBdKaVdheFzdj5w7TVemQcc5M8tnc9di2RclHG
         /c4A==
X-Gm-Message-State: AB4q+uEhFkyn5HhuH+tRKmkBF+OvX3TqEenON/Q0Zi/VdsHFAWZ31nAH
	bNBHMJFALqcFZG+YgnvfHW6kR4Y9xSuXGyYBU/2ebIKgV69HMZfRVpVJ9QEiLAhc
X-Gm-Gg: AZFdTZdOszHUA6/5BE03AdrS6PxmKM/n5NY1uWLW+49HCiw9KQW6vBfg3x0/8Kjtvnu
	bohcgF/LTNcxPdkiVFYep3b3r4sHJe2/t7fq4sPAxDFwDgKif6Fsv/UuyKK47CzfNDCoybPHFG9
	Dyo+hc58/cpinxcJOk7qPfslItpzHwK+CXNnuNOKpQsO1IakFARDJA0STOXG6U1DOWsnQfEYpK+
	PiJwGPMzAkMyJIOlzOSPfZuUnsR9Os4rQrkaysaJLOSBtB6O0PRzzUymycv9QJvM1lIyPhJBTza
	XGIuB3KiI3t/tTB6NI89e7Yf/9Ywbu3W8ygCvz6acd7KR/G6lLLbcVXfnyTVsNbmK9jQ7s3of8x
	5jkVetKD984vUBwj+Eca3tvCLs6sSVGujtBzKpx79342wMdxREA2DpxRI69Bz7Me4Mb1pqk6SMb
	v8ZBDEpRbi9q45mOCCllmpt4ehwnjnBPcJ9FRZy5jnXNdZNqGKo20M4/aXbrv1xxuRk1XtVqj+S
	G4fChj86KxzVaCqFiSB2QCe0ku8h0/w2ny+d9I5oANyLscJUJX5Ok+kPJGUQDPCeggEZaF9pSMB
	bh6ajytC5tBRA3jKPtd7PbLruYUEjPAjWTjs+SW8u/s5k6cP1tZ03VbAntcCCOPPgzQmIGgygNH
	fJUvCVqSpfNjSsSoWz1FNHoCubbZxEz5hCeWrzndavouQRceQI67Jg04=
X-Received: by 2002:a05:6102:578e:b0:7db:38e7:a6f2 with SMTP id ada2fe7eead31-7db72d3f618mr2670100137.1.1797005879316;
        Fri, 11 Dec 2026 08:17:59 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.17.58
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:58 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 08/39] gobex: Fix crash when the transport cannot take more data
Date: Fri, 11 Dec 2026 11:17:12 -0500
Message-ID: <20261211161743.4125097-9-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

