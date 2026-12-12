Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063822;
	b=ypHPcG5MihXsmJ1LzUeLMvIo6JupGrYRT8fM/VdePWwBF1+b8DtTUqUHWiXBoYlNDcSq
	 5ZJhrkE/GydANo7bZoeiGYH0+kSgeJdp0AHs/w5sVqPM5mFFlWbYrw1xsGrHNqrt70tEV
	 5cWY6i420ClLNC3KBIIByuLs+9T/v6leQGt6uZCbXAi9kC5sCJdWnFk+ZW4XgkkY7xrfg
	 TB2til4TdjFrVkyPnpe79VNSdaf4/uRfYloVEdRH7PV6CBoYZ4jxghI8AjZ6uLrK67agA
	 g+A5N8P9Ad+PlaSZSM1mNbN7/ldzYzsU8WCZ5hrHL0v809p6Y1R+eOLE9A2gtn3nfbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=we6ktnqydpo7S6f5KdY6QIW1hww0K3t9rhP78rDzwug=;
	b=scUKo2W80QVEzcyjxdZpZF42vk6ZyiDS8Pl1xxh0kqex/kN/nfP4zVL0qSOc4qQV68n9
	 0lzlckpxpr5xah8/lK7NmAmr3rrxdv023lXY4FMIqHO8MDX5VF/1P/dOWaEtx7hWyAEg1
	 o4Ux9iF9MVSLbE1d7Lzd88BQF+4TxJMQ6tHqQxTIE/x+o/Gr/K7bqczL7Xaz5sL1WEGEg
	 c4TLIBSW80RO6XS5Iq5hiI1OxLPtYOvlh1NVUZvmyzOs6qyOzwXKVD5GrYg5ES20WUpA/
	 Q0Bmp09MVtxrj19vwMXidvrysJmICmp/SfftXYqLShF2fjVSSRlngA40/9xct5sxp2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0smZcaIG;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DB3606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 08:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18DB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0smZcaIG
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b546061d58so3918407c88.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 00:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797063821; x=1797668621; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=we6ktnqydpo7S6f5KdY6QIW1hww0K3t9rhP78rDzwug=;
        b=0smZcaIG+y2tbpBb4Wzh4C8Y+dxG1gKMHfJzy+abjHSuWIlVBeRbLAkjlorYLV14mm
         EEvHJmwmAxxbULLV/TLdfQ/OXLF8FTWZ/dm1EjaXx56L5Ad9BeoTP594wABaB5LNfN1a
         +VEpyj0ekt8GrNjIFTbwehXePafen67kvJAQuX3VoaohYCvxJcIIgkoj9vMaMLB6+80c
         T74tIzvUSex/KI5t3QkJ2kdjQJy76bXQd6RiaRnmQ56pGSU6WLkopDW0ps7LBjJ1TdiJ
         IJkdz6gkKwlVDXdH4ncJB2ia9BEvnON67FBQZYRS48qwMwJ0iL0eECI5P6iD4P5e8E3b
         yGCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797063821; x=1797668621;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=we6ktnqydpo7S6f5KdY6QIW1hww0K3t9rhP78rDzwug=;
        b=rnzGG29Xi2lwqqvO4tCjhDUMSN63F7ZDUCg8OtPTogY5GAbuLc9AJt9SqZ1LC27W8k
         aB42K/bySD6DCBDH2YPQcnqOG98vAO/9bFa6hDFqAFNeWiAWoWMP0jHFsr48dz8Szdky
         16LZhBdE1QpjC+o3cYKNOzXl88Wgp+mzommGWsYS7AEDEqvdgbslij8qSt+KWIjcSVKX
         PmumcCTP+0P4t6YPDW1yRBMeLuZW96+TLg6y2nDJufEsWtRAJbdaufajNuGBFXy9jOgp
         MwaveXGkTljrvxjoePRadsj3NY+b6m24VHGLLnpfR2iCz20jWJmi7gLJWy7Qfi9nRuSS
         vquA==
X-Gm-Message-State: AB4q+uF/dKGm9Vd+FhpOdM+ra+Bh2CiQEQEZJMLQl0ZLEJQtD19Tg+2o
	HQEaPmc9f1dMp0aCWqtgCMVr1bfjJl81Y4GhsXxsmkUDD6BMRqnVsgnOsw0G248p
X-Gm-Gg: AZFdTZdRqy0z3Oz2mZ4mmImH/+7BCyqUG3bG99o4Kn+qfLfXBV13RxXLBlkOBJftujy
	aNrWRgcvhsaPvC8RtU3EHwZfT2mQQKjc70WPUPeH20oxjO/ugo8Wvoso32ho3aMfgPynhE+LKNp
	HKaJi1ubPiRKSfbDfdw7cnVu+qdOgKe4JSXUPVZ9PBrSbm1+bhz9ifxrZcbLT6LOlpX81OQd7II
	kAtygG7dSjfPENylUBsl67G7tyR4dRzhgDkRQzJMiHrdDrLTIL3jgeUScrNESj1DYLVYPQxJ84l
	wEBHYgcdK2dhX1ZLOi8/rip35dQVzxTjzVCqO1+FrRbXzNXSABaPJdiV6HDXaAdcBxxDWYfpF7j
	ktNCOU/80ZOIpdWn4yj6SrU8jM+I6aPhRhJWeGmZdkTX9XX0S/PtrieubQdUh3aalUL2tBSupjX
	Ng9QGB3pmUUtJyqc+9mhuddLim7PJV2zfS0Wgg2JquQMUv93SlTGryjfxi98KFGjPTcRdpRW4Tb
	mTFEJZrfYD4C+LDWVwxztL5vfzXyGQ+dRMVpcHb8OHLEgKKEPxCo/ZqHS9e/Raxel6i8iyifNWx
	uaet5jo=
X-Received: by 2002:a05:7300:3b0c:b0:386:2184:42a7 with SMTP id 5a478bee46e88-389fc909fd5mr275318eec.10.1797063820977;
        Sat, 12 Dec 2026 00:23:40 -0800 (PST)
Received: from [172.17.0.2] ([52.225.96.34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm5581475eec.4.2026.12.12.00.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:23:40 -0800 (PST)
Message-ID: <6b1d048c.b712b607.16c92a.7d20@mx.google.com>
Date: Sat, 12 Dec 2026 00:23:40 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0504016868221236049=="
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
To: linux-bluetooth@vger.kernel.org, yaroslav.voytovych@gmail.com
Subject: RE: [BlueZ] mgmt-tester: Test a lone advertising instance 2
In-Reply-To: <20261126223610.1073605-1-yaroslav.voytovych@gmail.com>
References: <20261126223610.1073605-1-yaroslav.voytovych@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0504016868221236049==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ] mgmt-tester: Test a lone advertising instance 2
   Pull Request: https://github.com/bluez/bluez/pull/2935
   Created:      2026-11-26 23:06:45+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============0504016868221236049==--
