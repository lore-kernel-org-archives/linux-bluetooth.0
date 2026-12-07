Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620674;
	b=vD9gy5gWit+D7gkYhTgIexU9IvnO7j1Xh6I3Rk3UALHxFnPPIFuqbWEuN6H2EjhN6OnW
	 YQ2sl1rAC+6NwF0RPRBotyvWbNLn0ik8nt0YSddpcFKWvdAfhANVPHo1npWBUKp3kLg8M
	 zdyq4krlCxZJkvuhzMaOyv6BbNunTJ874zlXU7/aBpA7b90SD3Du9HMPTv/6LepW8Zp1q
	 Xzgwp0upDvCeIpFcmDxGxALhTm1ZySWu8mWC4i5WxuiPGwRU/E9oxqTWMEZr3RYBSQBGR
	 Qoh4P3w9PT320iE/1lQ0M3NVeP8qO+1zfugfZNopy2hxW9dkLuw2KyLd90HaKMZeeAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ArH90C171I3al88kyP2RkBjmyuhLmrA4UXlfaZ8v2gM=;
	b=m/2MHvZq0SamzfNHswntSIuk74/ItjUBDQU7L9d5F2s5x2DtQm/4qrDI54Z+bG9mGJYj
	 jwhur5NFs6JzeBia95gaKDnrxxhVR5qaKkARsO/g3hm7WGUPNYep9GHmN7ct7x0ytc7ix
	 Aj2/AL7IGNUZbRfEwT5nqz/62SFv2ICZLMi4+VeKMUaJSmWlUPh8HCt9hQu1NapF9Phk2
	 OWsX2fOGFOPy2GEiDxB2kCVtY2RkTYhn7uuIlMd7s6ryi3t4m5My6TEcHbqIVo7Mt4RKs
	 rt9poKczyEAbYtepmJu5PssMV4XH0WvGahXbOe+aafKfYCcztFp5LzTvgpVE/gd4J7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdrDo614;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14D9606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 05:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B14D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YdrDo614
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4cd576f2aso20898117b3.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 06 Dec 2026 21:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620673; x=1797225473; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ArH90C171I3al88kyP2RkBjmyuhLmrA4UXlfaZ8v2gM=;
        b=YdrDo614yCnAEhG8Tyjkh6qNDJHdgVaWVGaYuFzqEM0dDZPTfLINJ0gFxLkf4weP8J
         gZfRljqcNVjQoByBj5KT08+6t/Kd3IBCVowdfaLI9QUoztoi102JQAfXNW2bkzGvM1V4
         v6faRCm6EqPypypTM6UwgBTdqQYLhQkr7iaUVqHgaO4KFg/FrYtDz1uQ7TwsXco6ZJGO
         AFLZni5Awp/JFQ17TRjrSrla2uKXhxi5SIICgiSOnu5YKSXGOO/WGAWnv6T7gX9X55Gv
         jayqAB/+5iReNYqRWQEVu48m/sIOQJ5M6RMnePngWEPPfF0es60UR/6t6QCn+VFc+F9p
         bUsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620673; x=1797225473;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ArH90C171I3al88kyP2RkBjmyuhLmrA4UXlfaZ8v2gM=;
        b=KMW12k3YQKuox8Qp5VX0//BvvIPGc0zPIbEhMoUNBcweWMRwp6JsLkilMHfwKU1BBC
         xYSOx3JOWc6EzeeC5nIkwPd8Xn7yOwVMz2yLOmv+PtwxxHR8M435pRnwnoHucdcihu73
         4WGbJTp1koy10kLKry57lfqg1VT0H4cykBrW4blxEFYRCrJNjFG8tzUxyLdDyUih9naN
         RWqM0u3sWlTnldB2jwr/xblCTx8JECcClTHffm01joDhaTm8CeX4m2iS5Ex5cfy84mlj
         xWoRTTCw1Zp041Ix1cRCbHDulXww3qDgLtB8y2o82fH7/Hs0ffD4mdcuAfLnuXVF/i3F
         K9+Q==
X-Gm-Message-State: AB4q+uFZf7+BqOOAtf34/7INPgKouUGu1dQgXFVTpBXnYZUeryXDVVc4
	yk9gNRlyIuh9V7cmRzIYQApKl+1tEvtOb04jcnzLFrnXR4LLqGX67zF/M/0iFQ==
X-Gm-Gg: AZFdTZdzBKCPYDc5BP18KUOBqCn+SsMSqfxUk6nXJ9cwRJtAe9MQC96eXfhsXXtsRNY
	w6TYBp/2D+juYF0B9Xn3kzRqz+fMj99+pRyvVPWo56X7+DWlT4nD23iAiH7dw7lgQMk+afzG/J0
	Tmd2hAFbgJsg4lT1N6XipnVyXcobNV3raM8gt9cMEWJItAiCfxN//lrwGn0uDNbgqfoc96Qk/C2
	dz6AbqzYP9H6QxsSYq0kwQWApk0EhoXEpynoWzhYa2ZfWzQXTomMswXLtDDdqj6L0+oMZhADSQc
	yQgb2cSci5VNyZYCK6h1UZqL8dwgrb/NT+4+VucbCrd84KgYOuoVaeM+ITeVIZzqojCVAbNbVaU
	83D9Sx3rbD/SMdnxpyIK2NbfW6+0+gX0zp70wRYbyKmWxF1TqDZ7oZAuiGpHe86a65tZgnmMLt5
	TniFSWo+y5etE/gHEWZsuDzV9T7Er/fwUSq9F2sJpOQqs8lAPOqkKTdS7bteDl3wprx7oa4EFWv
	1vQ5l9V0hg4PzK85DFs4slTUtKn6Yr6M5DE8wIVZtHpRyf18/E0SsR2Msdf+q7w
X-Received: by 2002:a05:690c:6611:b0:8b4:ecc0:2fd with SMTP id 00721157ae682-8b660d4bb52mr39546177b3.31.1796620672900;
        Sun, 06 Dec 2026 21:17:52 -0800 (PST)
Received: from [172.17.0.2] ([134.138.41.150])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660db4df7sm41231517b3.32.2026.12.06.21.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:17:52 -0800 (PST)
Message-ID: <6b164180.77321ceb.3345ec.bb57@mx.google.com>
Date: Sun, 06 Dec 2026 21:17:52 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1525909916733915590=="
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
To: linux-bluetooth@vger.kernel.org, chris.lu@mediatek.com
Subject: RE: [RESEND] Bluetooth: btusb: Add USB ID 0e8d:e028 for MediaTek MT7928
In-Reply-To: <20261207020345.22917-1-chris.lu@mediatek.com>
References: <20261207020345.22917-1-chris.lu@mediatek.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1525909916733915590==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1233777/

---Test result---

Test Summary:
CheckPatch                    PASS      0.66 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.31 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      27.64 seconds
CheckAllWarning               PASS      31.41 seconds
CheckSparse                   PASS      33.31 seconds
BuildKernel32                 PASS      27.22 seconds
CheckKernelLLVM               PASS      29.31 seconds
TestRunnerSetup               PASS      653.21 seconds
IncrementalBuild              PASS      26.16 seconds



https://github.com/bluez/bluetooth-next/pull/1297

---
Regards,
Linux Bluetooth


--===============1525909916733915590==--
