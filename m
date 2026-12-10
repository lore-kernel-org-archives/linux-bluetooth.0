Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878859;
	b=slw9hc2/DI5q/DbzMJBeg/hEB+mLqxsAWqZRpSjLVsg1CE75McIX/mvBo0x0XiyeNV+A
	 VttpcjbsrBe3tfQu2UT+KJRINy620PDCv8qkuoSydHxocdKBX76oB4y8WH23iypdNp0P5
	 Y9MZvths+JmFUS2IN3ccijPAGtDmprGKKCJw8u5Py03GzsO0/eNl77QZMsVKL9UUCD/RT
	 byj48x//4uIXgLbiyS25pTamei6qrVGDRK01f5WZi53ZFki/cdz1z6C5WqkcsM+LRY9hZ
	 R5A1n3fWxL3SWtExqTyhSSjSawplka003U9FzxqACB2dp/xH6GpaNBynRtacs/FHArg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=G2g4jdJZBr4q5HehV15F3s4ew02iYK6hwNx81Kc9V2E=;
	b=3Ho/7j7M4BjDTbSTdi8XHJDlfqSEbbm2zbnKXszX0e4DcPb1/PUbVqKyIgi3ewOYrXnO
	 Gr8PaaQ8D1V74SJ/rWwMV6NB2evFs9NfDae1mX0viO9cmjz8aZny8nuXrVQ5E8rS/pxNa
	 ci9XY60Afn3HDQJAoE5TQif9Wt1EsZrij5ZZL6RH5yt1jBy/4avvrGsp9lwF+vbxtb4RY
	 /zQtwMd2n++Ghj0rmmlkUwRAqRCPZbsK3dpGZAvfizZW+bfpuCCLb0f2Tf/aGDuEHroO0
	 KWDMZ5MX4nnkwKnxhfC3xqFEvxUG4Z/qQtkn5/TjtRdKATDaG1Q56RW7kP4zICzrw1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C5ny0Af4;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A812606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 05:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A812606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C5ny0Af4
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71b0d330acfso464317eaf.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 21:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796878858; x=1797483658; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G2g4jdJZBr4q5HehV15F3s4ew02iYK6hwNx81Kc9V2E=;
        b=C5ny0Af4m7SmcaSPTHsKl9lJw8FsRdozvjeajfc30fUwLJnDJwyJ8iEfqJtcviFlYi
         aJzoz4tclRpem6jFYtsAZ0Rmt+QF0/5ZtxnVaafTqShSw/Vb5GPJDBzuYhuCgj66AbGe
         JEKUc+W7CfA0wTbtx1YslkkdGG60cBEZHyRZtM0t4RUFBw5faZ6ncZPw+HHfpCg9aZw1
         MytVvV4g55Xk2CheJV+RwDJCObmVTfmhImWJUKMxu4r3bJ39TZJkKbcKD0FwWQ9Kucjp
         PNVoMlq7zb3oOsJh+sz/luOPU65uqwc5BpK9Jwr5pRvJhuseaL8IBogP1UPnpo8R45AQ
         sXeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878858; x=1797483658;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G2g4jdJZBr4q5HehV15F3s4ew02iYK6hwNx81Kc9V2E=;
        b=r/v5+puIjLxw2wloI9874emnwz7soW/i1BgAZ2YVjyAE5lH8yCkGJVDUsY54QgeGAA
         JmjetbAaOaL7GEBp+zIGdnF5H6qEwJilyNo3yHdPhwg/lD907gL5onbGIShW4JUq99rG
         9ly+chb9BnO99KZLHZ7CYjigyZBbqXLMDimcgk8A78krRXJZqT2qnV1BXlu0HsEqALiF
         hpgrI+OU2v+dKzOYDZSa08eGiNS2tDSRLy9x1JnUxNZL0ROFMzIqKhTyq6RTxlSOOIKc
         ysIDjuntPzt9mLgDjwgm4gDi4WDPqqSGC8c0YI0LbPZcTY8KX9lniuEFrbB8U/FypgWn
         ZOQQ==
X-Gm-Message-State: APuU4Z8S5n4dCFZYNMHY55X2PCrcdb+LDp4dWnHos21yFDUe6TIlQ63Y
	sAEJaapQrrvzZtCWeCjtgK3rqNC67iJjrQesORBrbaI5dVKjzhFeKnXJ0naoYqkp
X-Gm-Gg: AZFdTZcmwXuK0V0fC5RrrLXpnh2N1kMZMPrfjQ0sIsD+4I89ZpciIcKeiwK0geamZ2O
	Pyq2ixujXFLwuDhHO+gSdxhj7wIIxaI6pBUSCBgbpcYnFVW/wOGCqybG/5qvNG8Jf8VCsi3IBx/
	8xwzXBDbfD1dJA61u7vx4bqL/takikKvWGQgO6fk5I13dwa4FNtB/TQY/a/wV8+JWDimEBQ2GZw
	7hM6DAs9zTOEI1Whj86OQgCbr4dFVvYbkfb2tJx0xN6RYcbGuUfRDIsTZIBAfzrrlFW0qSPw26H
	syBzCkjuFImpo+fCvcu1fTxMMY4oPTe9yKUTMxrMFLDLIX98WKtgBNgktJoj6Faz6LQ5nm76bjD
	ld3SVBlP7kf+DUggcCJKjAYIGhwpsUGj28nYElFicdpYE/09KuUJQqvPRfkgoiVXKaojRMSNADu
	p5hIDCRmv9bwmcxjh3lQ65iFEvA7OFyLKE1LRsN/Qh3m4PM1Advv1KYW1i+qgQAMGILc1mMSJhp
	w5+pamfunbcYYDSBzTF1CzUAG8980cWoktlN8p9x5zkTOt4lLE7KeQgnrcKqg==
X-Received: by 2002:a05:6820:818f:b0:71b:1ed1:4f57 with SMTP id 006d021491bc7-71c37d3dfc1mr1199911eaf.16.1796878857787;
        Wed, 09 Dec 2026 21:00:57 -0800 (PST)
Received: from [172.17.0.2] ([20.29.63.200])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4137369a34.3.2026.12.09.21.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:00:57 -0800 (PST)
Message-ID: <6b1a3209.fffb5d27.39e28c.779f@mx.google.com>
Date: Wed, 09 Dec 2026 21:00:57 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0345090710976282165=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: [v1] Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry Scan
In-Reply-To: <20261209181945.3216459-1-luiz.dentz@gmail.com>
References: <20261209181945.3216459-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0345090710976282165==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts:178
error: arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts: patch does not apply
error: patch failed: arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts:383
error: arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts: patch does not apply
error: patch failed: arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts:76
error: arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============0345090710976282165==--
