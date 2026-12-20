Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731910;
	b=zxAFHJQ6COAo4DukdFALOZQJPu94r2J2/x6MwN/KulE9EceLNqX9v9+MpAw//Yw6ZlNi
	 iv0kIUOGyVjBmN8u9tL8x4mRJfcvYC9oQvbbuhPR5J5iXZI2tZ3iO859Xgop1mPsE6Ike
	 cSCZpyxJFjjIkZ+Xw4u5tMMICZvQtJBtQD6ORO+20DqTYHE8omF+Tnhvs3TqfzxvGRZY4
	 NIWMRHtGDN0ga9zGJMrEsI6BP3DS8TCAP0WY1Ip71B0iiHJZ6uhT07infKCmcFbvPd0fp
	 AI9i+Mz0TLxA3ptOkisFC+6rkfEKzzkmh0Yntil9HVJuj0/XxN3q0ppI37eWviFERYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=O6dr8ToZwSMEqJrw4MJOrtEBcPrUw+bo/8oWzaqfeOs=;
	b=cBqHOnJrsTQCSvKKO5qVnajCkM3mpFbBOXFkrK62PaAAa6jT4ZwiXMvslgmCUVBUf5V3
	 tKBMwggzyEAlSW0h8AWQnUJ43+zp35oG9OCRbMyemoYUumvM93/x4JP3dGt1i0MCh1K7w
	 yWHRcH0U5yomz/FULlUIrQW2os9adMirIx5HVnQ/X20uASsjK+EnACTy6caZvTAY9d9gS
	 4MeEOy4/Er0CTjo6+MvJj8Pdup1VbiyWGyh2YuCPMSyBFDCTr0Ylwent1wv7dQhgLYIIJ
	 DXmBqMev/ulhg5qRhw8uptCUjWa2k+hKDc1cjRpb1Win+kyHAr8xcY6Cxp0sVSYqzgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="px8Fo/s8";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B350606A339
	for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 01:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B350606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=px8Fo/s8
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so4926922c88.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 17:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797731909; x=1798336709; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O6dr8ToZwSMEqJrw4MJOrtEBcPrUw+bo/8oWzaqfeOs=;
        b=px8Fo/s8/iKDvpLKubFbUPmJoocXP9xe1//1xcpNUl5pWHnUjeUYVwPlFuohXZlw4G
         gxZ97ySNUI2U1UWzxUcf32fMTGBPa8Na5bDM+wfrNKNd/VyFa96ITuJR4gIr0OKKYRmz
         IwOik9wGtWxR5oLU1Q2t807hc5nOSgBZVpf7AR7ttYKnwERQ57lP62LmPs61QUgrqCbz
         BK4IBbsjf04IRnvsRMlI9oP72f5Sdf3HhDAoi3lgfImoGpVJLUanYD/j+XDg6W1dr2kB
         6jnk+tMG259fNYoPOwz6ObLN3U3A0G4KaXcGH/Bv1hTFyl7HfaM1Z29cXRFdY/zuhlVN
         itZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731909; x=1798336709;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O6dr8ToZwSMEqJrw4MJOrtEBcPrUw+bo/8oWzaqfeOs=;
        b=cQEzlnmiNo76ofY466A/kJzllUiJDuSrB9Igi220lU/mjnI7h17Ri0XzlBhudPhZKr
         jQb+hLEJqNBQklvRzDxCwIHIAlTXefq8YMFA/zDYd8j6HVyU7L9aI/4zHQbZb/RNkJHG
         STXT0ca4dldT1ad0L1BAmpUFRYQnGO27U3jvtxGpvc0iCPV7EcmixeMMe4SgeVONACEV
         q+GtK5y4HLMgA8eb3HCXF/wrDa2pB1NBoOr6UOKd3vSUdljUDXG9BFf3eZz4pk3RNce+
         pS1tDU6F++2ZSwhO0b0QNm8rjHZ1J0WgY0mE5O0lTM1dmvG5i4q0NJmxh0Wiyb5vMcZY
         BsJQ==
X-Gm-Message-State: AB4q+uH/mP9Drtvh9HyPWK5fgN2AtIvtbXIRUYBKnWVB2fFyZFJvN/vw
	b4XnxXg/y+e56xPlbpX3a4rlRLpqfMQF45SiYECHT+2Ope8C/uEofxq+y2uDdnLr
X-Gm-Gg: AZFdTZeRQv5ocDgJKCOWeFM8YkQd2bRKYoSb5M0PCxYFT5zxIokgiKghUpBUlmtTmFW
	/e+IrzRL0/Q3EnuR2GywEMdHfcr5VZ8d/adv4rZhkbOYM4liizP7vHhbw89IX2SVOvy/UdQfigG
	fNAdDugf5MbMklg9nUsfDHDKPAGNUDTS76UfyABBbma+yFLMBRn41Xy5D1K6VfSSH8A9uYIVCOt
	au0hakyssp1TyhSKcs/7lRsIQrNGoe6HMj6EteC8Lm+DlZVhOmbQOzLeFCFTiW4hsxWcKmHX7bG
	4BRgCmEguCGOVoudNQ+VbtYjvoQDvjdJK+8oJMZB10mMeJH4LQV5L6hl6shgAyqQeFjOQVyub+O
	86sBL4sbU4BThJU3ezDOMyASXeNgdzWZLv5LvAFvFFJ5JA3bFYV0xdXH0X8QG3vH1+iw0THCkuA
	q8E2J+B8XTUj7pxFuZy2FoS6+1e6+HyonigeHO0VPerFbfwiimOb+f0Q6+C1qsjd3JO1CKea4rw
	YlsHmiLqLJH8idt6DMTo+HjrtvnUVows4UHqu9XY9cCk3p8zQN9wdxPYB6GfE1T9ZoeO0Q6zGjV
	QxHXfzI=
X-Received: by 2002:a05:701a:6989:20b0:1c4:52cd:f658 with SMTP id a92af1059eb24-1c452cdfbcdmr270357c88.26.1797731909123;
        Sat, 19 Dec 2026 17:58:29 -0800 (PST)
Received: from [172.17.0.2] ([20.169.60.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm10628543c88.3.2026.12.19.17.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:58:28 -0800 (PST)
Message-ID: <6b273644.c4b00b7b.128a31.f889@mx.google.com>
Date: Sat, 19 Dec 2026 17:58:28 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1431592717875520722=="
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
To: linux-bluetooth@vger.kernel.org, weihong.guan@gmail.com
Subject: RE: [BlueZ] device: Set Address Resolution on bonded devices
In-Reply-To: <20261204164201.865006-1-weihong.guan@gmail.com>
References: <20261204164201.865006-1-weihong.guan@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1431592717875520722==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ] device: Set Address Resolution on bonded devices
   Pull Request: https://github.com/bluez/bluez/pull/2983
   Created:      2026-12-04 23:19:48+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============1431592717875520722==--
