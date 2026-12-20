Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774604;
	b=DqUko+4gG1Hc3rdMoqzWOel/ekdLYkuWooA/m5eHaD7wtrlmw1pRjANq/YS1xegNEKrh
	 UiuibUdlankSTa7fpjKPJZzvWAev0mtJtYdvVL79ENj/YLZLwyvaO0I1b97lIwPQLzAct
	 t53TjyONvma9lxi7Pc+hwaF/RYdNIpyi29WGNC/9JaqiJanmV6n3ilzqf0sPFTejt86Nv
	 ML+IVxXp9lPXqV33HCT73LuF4zBwFLaFZKDEk4BX3cBIAIZW1mbANFQd4H6ZXex53Ej/H
	 yaRtkCF3O0Q/S6HjwJltNNTacrxkeonvqLqVMGQpGF+G8uPV+LWNqX5Kw0MHy9DR28A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=YKcPYzcKhxNBdjGiekunOAtHZmJYeKVrmB5dfyDJScE=;
	b=oUqkDxb7+o14av+jAdiQjWRIEFC5nnO1W27qaJqKKuQIqq5n7BfFGsj7v6PiKg+3nSAC
	 BoVLajJGWv5u8U0MJaOqKtwKRAi7ONSI5m4nYTERIG8GIGXL2ow0QdVhKaqDRIw9FFYqS
	 sHKV8p3tNkgaXoqeEYCjDtgIY9YIIwE4P7M8ULWJ9Bk0T0QJ4eMtrl9GYFafP1D5xabUa
	 Wx0Lwu28JYx8JBz2WaB0+JyD81aBP56OdT6OQJoJk2PXCQw/gTKrTxoBBuK1pJA7TKqJ9
	 WPNzjLqUkLUcg0L28OvjIfZbtK2Ogd4d40fPKLRzRLUxyKD+c1RD48RWBMhbANEdrLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cg9NBzhL;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B54606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 13:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cg9NBzhL
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f1d18fbb98so24911075ad.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 05:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797774604; x=1798379404; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YKcPYzcKhxNBdjGiekunOAtHZmJYeKVrmB5dfyDJScE=;
        b=cg9NBzhLHZBGL+5dIDTxWpdipRrAnsRSectkMxOROS3mg7vvG415Eg25G/qpjuqIfX
         FGQRox+edCBqhGJtm7XjYckJ1jH3nEhu8eWfon2HZIf57/rR07qzNufRtlCaXyLx5Ppa
         isX3twdJP8L9AHdel9iz4m5Mbxph5e9Fx64ovH+F2fvpIkxNUmp2wPT/BK0PzYaYonWM
         qV8ruzMWELbHQY+OxDbZUj30/HUcUYey1l2efhUz2SJtK7VRx08g7gWi3PsYXHVrRIix
         MUfO36lj8b1xQs4NsMS6PQujSFo8LSVhb9CaLQ95iDhYSE02Tw/4va81c+B7cvQqPjJm
         g6Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774604; x=1798379404;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YKcPYzcKhxNBdjGiekunOAtHZmJYeKVrmB5dfyDJScE=;
        b=rTU/QAtB/jqCfruK8VrU4qNDbPCeXSI5sCDe/xbHKFEm3tLPCgv2cPS038ijqT1kOR
         zvkE1vc9rDizUFwsr71ozeiZfWzo2gtvwlJSr3GgyyxfbRhk6tRcNfN5E4LoSa0SkTI9
         U8NMOuMWnUK7PjbhIL/AkD1ysq65gfnHx2yhtf7GLyOZqnYkqKm3erXWLxMGmqlPB8Ir
         NVOWJYxKBx8Kq3hT7DCH2nGmnfzmGZ5b1j8oyl0WZzRoxXsPY9r762bJi5nFMUDkQ76z
         QddQ2E1c6b1usUKg1gZlazsjnJRCT6SVMpp5cyvrX4FwBGx+hXM9Hoy6V1q3l2uVxhpK
         hMiQ==
X-Gm-Message-State: AB4q+uFuCcKeBDC0cRFYQiGwqZjo6IvCtfHHpD4cYd6KpqI5byTxfURy
	CE38+2hEXGwAL+1bibewdBNWiGMYZWjUOZ/fFzo5hGfD+fw9QDUa3Wjj3Dk88lZU
X-Gm-Gg: AZFdTZcci9EULEG+RkDcN1CJaldQAksMnwToxBxQrYAZbvccRNSS+8c9r9VjFYyrTOO
	gufSLQvSd1d501dOTDPGI6TDmDjFA0KTEKZ6+pH+0jTSIP7Am1TnuO2Otrwuji8BVThuc4WYNV8
	f4X1XyjgrBgqC7mTy9G2GzimU+DSd7t1y5yXhfsBEWhNdvXn+ioABHK56Kqpl8UlKqAyPVg4aBZ
	oikiiAhGdK/CEYQ4MepxskoAeL06gxGZ+HHGKirSOhOhfeZWXD5z3RDDUTLKST7hbo5lT4TD8Xa
	ucIrXiYTgPIETksE4sXSTiok5pHYPVmosOtd7EvU0Idh7MfEH8fv4XPHUka0avzamOL8RbN5RZg
	02HijyJpnsLbFsciLNin9SMieM13e9yVkmkIfxXugk2bHxAoKY0lSIcFOL9gekxA6SdXkoFhZcN
	5OnwbGJp4IlgIXGA+Ygf3KoSVk4/BsmJ90TePIgEBZSYYhjrWdZ7qB1ntf3DUBUd+kliqVmHUKk
	TiqwriEhw8POpGlc6PoaN6dKkgWGnNT3UzfBoE4qM2sE9DPdjgpb41DgSZP3a5GItpKgPrP362l
	0za2fSg=
X-Received: by 2002:a17:902:f608:b0:2ef:f312:b848 with SMTP id d9443c01a7336-2f590edb5b2mr33724785ad.48.1797774603828;
        Sun, 20 Dec 2026 05:50:03 -0800 (PST)
Received: from [172.17.0.2] ([20.3.239.106])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19d09asm26856025ad.7.2026.12.20.05.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:50:03 -0800 (PST)
Message-ID: <6b27dd0b.be090b0d.4eb8f.815f@mx.google.com>
Date: Sun, 20 Dec 2026 05:50:03 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5579072791748676583=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: [bluez,v4] tools/test-runner: Add optional mode parameter to -d
In-Reply-To: <20261204-tr_mode-v4-1-320f800a9063@oss.qualcomm.com>
References: <20261204-tr_mode-v4-1-320f800a9063@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5579072791748676583==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [bluez,v4] tools/test-runner: Add optional mode parameter to -d
   Pull Request: https://github.com/bluez/bluez/pull/2984
   Created:      2026-12-05 13:41:32+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============5579072791748676583==--
