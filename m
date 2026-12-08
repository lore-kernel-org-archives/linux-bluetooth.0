Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737292;
	b=HQm1IPXwUcGou/GctLBY7FNjGg4msigfxd6D+/kyo2Po4fN+sBPDEE8deQlfkONsdnFs
	 +5qxXwib3Q31Glkb8l7lz1TQi//FmXvvcH14MeXuDfHLWaZB/QkhJg+E0N7AupnDts4pR
	 5E0fTHckJLUB/57oQbHFtIaHnltcxpO9korComstsudg9/wLEqW3883HQRIqL7vLvMLPi
	 ++bWfV166z2u8uckcMMm8Vg/fJAfusIkwlfp0FU+07iNrXzFdD9Y9nuPdZs9TfkCWsa4F
	 mJ88imDvDw5Lbx1K/qjlgmvQ+a6/5GMvBAlZlwOX8qKh+MCzgLciY1qpj7Nq2eL8gGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i4SpsmSRM8dBfIAtESk/tn9LAqdgx+m0X4LFvt9iC6M=;
	b=eQGH44HWxrmHq0jSY3Dguezdy5NbY3V+5wFmXwIvHSTLKI68+Xn9BHEFnz5yuXBACKxm
	 VG7mByRvYjUeVgqMmjw2KCgFlLTODbhFcE/fiMSxsHszkKFAPbIHM8jTu8mk627XYxc2l
	 JeSK2A6HbF/yDunocc012XNGkDHhrQG/tPGK4kPX4RPcweaR6kuNTfN9yqmSXK03oK0iT
	 pPiu7MiDFkEorWPrYkLVd3CVx3o7pZZegxMRKSekbGYzhkzXw3Tpd81Zl/ulAw5ob4YIS
	 mfZOhsVFTmHaIPmRSvbgdAu546NHicCW951vxtfbTJZyhjyifmCHG5iwUm/QEWxgQ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=ghKkHpGB;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1A3606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B1A3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=ghKkHpGB
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso3409715e9.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796737291; x=1797342091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4SpsmSRM8dBfIAtESk/tn9LAqdgx+m0X4LFvt9iC6M=;
        b=ghKkHpGBiXUiqD1vuW6HUD0kwd78A2flFnzDaqKrfAw+s9yPxD0ESAAjyu8El3zQjm
         yfepCL3bI8u7Ak79iiF2BmxPP7/VQBtO3LLZVjNgoGarRiWMs20UKJNweZlj3yeYdkw2
         6qnBR0oi9pq4vBum3iUCtQkCcgYXO8DdSNa2c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737291; x=1797342091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i4SpsmSRM8dBfIAtESk/tn9LAqdgx+m0X4LFvt9iC6M=;
        b=nWuhaxbcDXoru2Nx5YWpm9DQdRx99eWoxq8TqVtH72kuAKP1aa5PvfuQpEw9qh4f0h
         h0WlNIqBLihrUk9Blay61tlen7Pbl/wH7JIqB7jM9JyyDKJekQ36BaPYtKU6KeWY0Lp/
         aRH2nRPAZBMyTjit8xBx2yhopAMZEPkzKoihMmagZeQ/UcTNKwgh8XoclbCNGDecxfmJ
         TY2T355i4FqfsQtgaZpbjEMgH4FCQSoh9eeeJzu2vVZJyU+L8Jl3/YWX/ShVEWCZTobU
         T1XKgjzF6H8NMMfuYjnWrTjQ0/NP1ogpf9ohk2e+n8yw6ZroNOMHF+T67QmmaTzeQ2+1
         gxsA==
X-Gm-Message-State: APuU4Z/3atQCGow2Y6DaF9xis8TGxbC7CC0D5bgRjVR/fHUEPwMpZ/eh
	DeCJQTM+OAJC1bYqcY0bR/+Tw0EAL2KCiQkbRjyQft6fjw54RScFhGrBl68OQPE5FqtdUOUWUgL
	++3FRji0=
X-Gm-Gg: AZFdTZemoPcp1zGeW4CRdAsqwKGmve0sfTiRRnvMdrQ7NQhRVWspDdVX3OF5Ow7aQUg
	UqAA92Esp/uNrBykXdEY5M6Wn6WyZG5KdNmlldeA/iy59cmtc+y1+Pki8HRtBQl8psmLbqqB0kW
	wEY4DDPOUkgWawqxXcUTPwZxZBQSE/4oJiKX8eMD8XKjhcCAGxgKvV6k/cpACrdNHGXl8yvOpeF
	lqAv62ZE8+zbHYMI6Li4A0DIUA/55u3ebPLQz+/GnRi1liEqwME3FEhrlEFMZ1H4/MuCA7gpIEY
	UrYyxrznoyAB5r6aAwuIXtvhN0J9fmIiUDRXBZyHfcko16Z+roSFmlTvWs0HAmttYwsJhBjXHgk
	ukTyUpy5GCPCJp2XYZOBuDESyAdEwzOWLBnAdKtYKaV6GsrJAsniYH93oVqkOmpgMpmAXbvdNvP
	+cVqErgtiFDaNNYqQ+wNnRPbrsL25/j7Qfse5P2bdplG6TijbpjvHl/JrEWdPcqQMxXh47JUJur
	sxqrNbiY4f480XsiAo51BSbnnHNQMxZoA4eQIvexptzAFGTw7DZsx+Kf1MEg70H2LPES5MODm3x
	1tzCbStAhzlMG+u5d+P689mWpsoKe4tCTYT53LhSGMOSoN0jF/H4LEts6ecl8D9iZg==
X-Received: by 2002:a05:600c:1f8d:b0:4bb:f0eb:cfe with SMTP id 5b1f17b1804b1-4bbf0eb0d1cmr244608135e9.29.1796737290889;
        Tue, 08 Dec 2026 05:41:30 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm32813753f8f.53.2026.12.08.05.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:41:30 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 1/4] l2test: Authorize deferred connections on the accepted socket
Date: Tue,  8 Dec 2026 14:41:21 +0100
Message-ID: <20261208134124.2073685-2-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208134124.2073685-1-simon.mikuda@streamunlimited.com>
References: <20261208134124.2073685-1-simon.mikuda@streamunlimited.com>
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

With -W, the read that authorizes a deferred connection is made on the
listening socket since authorization moved into do_listen(). It waits
there and the connection is never accepted, so the peer's connect times
out:

    l2test -r -W 2 -P 0x1011
    l2test -n -P 0x1011 <bdaddr>

Read on the accepted socket instead.

Fixes: bf52d63014fb ("l2test: small improvements for deferred setup")
Assisted-by: Claude:claude-opus-5-5
---
 tools/l2test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/l2test.c b/tools/l2test.c
index d7a52fe0d..906d70dc1 100644
--- a/tools/l2test.c
+++ b/tools/l2test.c
@@ -885,7 +885,7 @@ static void do_listen(void (*handler)(int sk))
 				goto error;
 			}
 
-			len = read(sk, buf, buffer_size);
+			len = read(nsk, buf, buffer_size);
 			if (len < 0)
 				syslog(LOG_ERR, "Initial read error: %s (%d)",
 							strerror(errno), errno);
-- 
2.43.0

