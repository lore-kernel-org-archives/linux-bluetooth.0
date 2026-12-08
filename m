Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737292;
	b=exipbR67hGl25v0C7iimvE/MmJmjb4N5ufDIu1z9oTajPZDLvR9MiyMhw4q2EiJGjPMi
	 NyZb54MS/XaOWfJ59FYoDtgKSFEvyvi8Au6dQSJOFQZNKPLpeW122C0ENbZaPrCJAZBy5
	 k/tn9xy5BuiQw6GbH7lj6o935BVf5rzuCEI9TjzSMmcye3XQKKWyiPgcQSCWZWQfE2MOW
	 /LpuoLDWByeDuMzhzWvXZkk+xqr0/RgI3QLkUTs48igFqzaG15wg9DR1StBrqNXB3Qau5
	 0UvLiak/gUDE0Jkth+stXqJKNEW+VRkYv8Nb307M7fBVQLE3oQGynwMaJecLM8Ul0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iCUzUC26vPla5mHFut8/xDo/6Y5CAc0mhvZrP6v9Ts0=;
	b=QFDkvf6Zlca/ZBn0Ns//8VpT9pvApH78DqLQVrV5UIbKe2guuT2aXp85SEOOGEmS86wh
	 r/pmjT36613FDHbBVXgAGhQgbkQ3eq2uDWd1akbrWdvFn68cKOKXWr+FPgWvjo9szs8YE
	 6XWwniQ0F8DDxQfj7qAy4gRmNBY787S6AE7TiuYx+FeNAFUZKUsT5WTif1A72/1wKY0sZ
	 eG7YbmhwPr2dn/1Bn+gwT/IvwDSw5b5XC/GsdeewxZHRlhldFwEdVRfPo6koKB8n1QYLq
	 5//Y5cSkCs3c9AAMSnL0sdm2kgvUBYsAYwKCFyUhGAexdTIcINLpPd9fqr1kEN3YywQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=p0Gdizkj;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D08606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=p0Gdizkj
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so27975285e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796737290; x=1797342090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iCUzUC26vPla5mHFut8/xDo/6Y5CAc0mhvZrP6v9Ts0=;
        b=p0GdizkjrU2U5NvZgLAck+inZ2KdYIZQi0BZ+MiHUAJInkaAHWnNz+sUQd73oWA4rR
         sGKtR/oAB1XepZqYbsVZ/vHsOSpiPwltiF9qsT3zI7HvOK5j0OXDItCeABHR8xOQ1uSJ
         NspiEj1bFRxnx880gGzGWLOxBXLRC97u8eMks=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737290; x=1797342090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iCUzUC26vPla5mHFut8/xDo/6Y5CAc0mhvZrP6v9Ts0=;
        b=Z2wQlP3QijzxgO1BvLjRYgSiNwm5hp19gWpVi9QH5qtCgbp3ART2RsYtyYNugoC6RB
         9JI9VCDFHg8tCXINlaBtIrEHKUGQQ4VIiUaSGUsioT9z2T86SXtCGURiRelicfEMao5u
         dR3/WEduF/36/i4xjI8BTKD2Fl1AjbnCdJAtreozeg+s0m1RgzQwvyoZop22FvTl0huh
         TRXhGEh/iproqoeIQzCCoT3GTPDeDCvtBVQXvw3aDPKmmkzcPD+Kih0LAY1ZWN30HbfV
         HaRgUOF1DGG82+3Sdogi3N6zW5SMqor6Al86I6aq2uixf1W8yQmB91l/juIDOQNYAvy2
         SsEg==
X-Gm-Message-State: APuU4Z/dIeM7GGfH37bmoANTQQqVZDz+2c+pqMEody3yDGQfh68knwn7
	w4tbYRx8mysog1Nnv8SMrnFE1j4quspJvcKTob2URV2Fqu0g5sKk8rNP1ipWE2kaSQXkP+oOQZ8
	ojeziWDk=
X-Gm-Gg: AZFdTZfADQWLGk1hiF7CeX/jcm89v1lSd5/DCPP17NToqUr8sBmRbJbxlLlPP4gvWaL
	zbrwMs2jBweT2VTav51X3+3twNCx1NszbUU8VAZsE9lMVVYU7izPedELioHCX7QzWqbrm68QNuJ
	uKc+K/h6HHV0E4cD7bNWnK3kmLYNT5kZ5KXdqdCY268YUkuneBFDBF7jBDO43ocK/maFu8reQLF
	WemPBRP7/ZNUZd+vD5Beh8ss3Tk1KvcNFKK02Lgih6TdUIMHn0cCpZIPiy126W2Q4aTxgWIsBM+
	wOIJcipIH7V0a9vhu+uEk3Cd3a+7YfGDfV7gQMidTE0CJt8zNS2QpPG04xvDLLolYB16Odkbkvm
	r5LSdGF+nsO5/5W4qh6mcO4cVX32EFzP4cHCw1d9XhrIBD7lUTkGcbzrvQgmO6NlToW0oCcUljo
	onKNtEyOFBcUopJZGn82lkA7xhoxdWD6x4MiTphaPtp+W192BkybgIhi6lJ8pb5CmljhBhNOLYf
	e4XK+zFBZtpk3jv4TdzNAvnAq7HgwyANrO8UyIqGj10DCiQz4a0Q3RO5q+4bPmi2EljEUVpo3L9
	hHdW/livDyogwBQFnf9JzBZaBZ7P0APdK/Nv9KWSMrQE0a5CnNlWc+NfRuuYhqDOKw==
X-Received: by 2002:a05:600c:1da2:b0:4a5:87b3:ddc1 with SMTP id 5b1f17b1804b1-4bbeb8d7524mr280537415e9.13.1796737290492;
        Tue, 08 Dec 2026 05:41:30 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm32813753f8f.53.2026.12.08.05.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:41:30 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v3 0/4] l2test: Several ECFC channels and sends on demand
Date: Tue,  8 Dec 2026 14:41:20 +0100
Message-ID: <20261208134124.2073685-1-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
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

These let l2test drive the PTS L2CAP/ECFC cases that need several
channels in one request, or data sent after the tester reconfigured the
channel, which a single l2test channel with a fixed frame size cannot.

Simon Mikuda (4):
  l2test: Authorize deferred connections on the accepted socket
  l2test: Size frames to the channel's current MTU
  l2test: Add -j to send a burst for each line on stdin
  l2test: Add -k to open several enhanced credit based channels

 tools/l2test.c | 169 +++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 155 insertions(+), 14 deletions(-)


base-commit: 96e805a6b6bb052d4d2e3d73dc2b703f298b0349
-- 
2.43.0

