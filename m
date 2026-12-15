Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320265;
	b=KGF41Wgrb6ICWjbaI+G1Lp+OWJj32i+cQS5UKV9olHBl7jRQeCIEoeEJykTiDjfqvRal
	 16yZJxEBbirpwWsdLeQeCcEhVIbU7AnuSVf1RXE2wRorV+EmtNYaeed+mmSUl4oATd83K
	 rLTXY0h2wxf0WOLQmDVUQT88BThWbrwNlnWbSCCYezVxIfkzHPCA056qzt1/hfqvkiN3f
	 e044rd7lBl5LI7/N+aJkK/cLG4bMhUwzM+77vZTT6N7/RDS2BuDLfz0OlU3zT+PodzPgy
	 AFmHYuQ+9Yk6eyMz60Jupv+Iy+cTCZHNkbUZPzVSd7MaH/8JtmDl1qrMSVbb0rlJEcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3GQ2kvlZ+PHpDsJ7ssVsrPShBiws2bMXspTSOdy10rU=;
	b=w4UFO0l2dnvFj6HQkJBCVr2vHsSoAN9IQ6g5acuf+P2p6VU7RDcI7o6CQxM5rR/bu4Gt
	 k6Lsc6L7aL6dXl6sO3X5ta4dw9vBAe/knJt6eKpXZ/gxFHrP+FFB7qbInvBUxaK0i5nci
	 qTWbkCygnSY7swOm7Vecaa0pI7tOYspyV1iTH/+4WXkUk0iAG0Z2Y2W0qzdV0Sb52wIwx
	 JZsEzDdLcs63ozI82IkEBULY0GXvLLZFWWUq+NL+kbhJC28ZVdHa4qkLbbMoqHxObpvJ0
	 KGZeTvQlrbErMvcif+YAKynow3c3YbQCTqjwXWdazHeqSnIAmYb5svMhpYfGR1+xk/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEAC0GwG;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1F2606A33F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 07:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF1F2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEAC0GwG
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so580367c88.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 23:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797320264; x=1797925064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3GQ2kvlZ+PHpDsJ7ssVsrPShBiws2bMXspTSOdy10rU=;
        b=vEAC0GwGaVOk0LrMC0LpCOwpvGPSJJ7jj9B+H7euE3PiPZeZntBsReaegjsmdsKYHq
         R4rOlYBjL9K/gWpU8xvPMAgf8wCzKTg2AC8IN/Ox9I1pEhVvTGd5Co6Gyr/Np80DFJmh
         iLj3SQbwNLVTl9AKtVDoQAac50zLS/PVYoeR8L5jY5jfqNZOMeEjALYtbAU91OBNq1jU
         KJz7uHSy9ZpfwV/hxOQdQBTIC3Vc2RRDamJoosq9OBRHIHWoM12OWQkC/5bplyb3Obb1
         lb1IUy/nFHATMGGA7pdoShFQ80bmF2+Bd+J/thVO0t/yqQ+qjmkRwc6IrCFDsjzbyJ2I
         xBzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320264; x=1797925064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3GQ2kvlZ+PHpDsJ7ssVsrPShBiws2bMXspTSOdy10rU=;
        b=2qeo27UW3eegkqm5NPdE9y7rJ4FFuxTXN39jRlYlAzDglTMEmtwnKrSeQs6OkxGgNc
         6p6MNo4onWzJFBUbOXrsXlEz3zIRCcZOpSmDuTVnDHWgJCBufqo88klx9DxKzstbQSML
         jPJuH5X5rN8lCXi977b8eEt7izOpWELov1P3YsP59czdGyY37gOEI6+LKPLOr+l9PCAe
         e2nllGQ7q89dQpUzzfHXIkAPLG0GKArih7LYwnBEV5f3dThzzAhXIAhvhihA/QwHfDM7
         gGD/9627mRNySfrebB8owQymPiQxbtVGgn8Umy3v6DAc8iyKaY565iRkc+D2d8QALiuG
         B73A==
X-Gm-Message-State: AB4q+uEcGTFm/kXiuhFmPc4VLnFtdqbeNV27KHfemuUK6rwS1yLcOlh8
	KXv5aly0xyunA3tt7ncPiXfT8VSX0QQUf4jpGLtzNfGt7HyhmY7PCVHu
X-Gm-Gg: AZFdTZfoMuTve041TJsu5akt0MB2labS/Gn4Ft9JfqWh1FO9iIPEgOY0fA9D3Pps6jA
	wuO5F59eVIeNhgaNk9bQZrnS99xlKgVVyuzPNvB8bTWexy9qaxdz6lQLCCpY/uAK0HVL4wg4CMg
	008z2e0dZXleJGC+9DSGCksXIducrB9RbYv+yeNYZANTKQYG2j7488kgBqxoY5h8Xh4H/YzGPT9
	xyEoXE1v4yOZCgZUoWm0kEAL9fV3obSn2DKV5VHKYWSFtYK6kQ3b7roJaTCIz8ytfQsST/Wpr5u
	JL7nbUtI43EnzY6zdO285yiomBvztQHryB5M+jyd98DdNciMIg6UN46tpxVyUrQ8chg4o7NzsEL
	Ni2QNP0hN3rMXRQji6+lfda83uoGf1AICnoOyAIfg8f5dA0MrG0pJgKIlYsyTc1qqhpPj9uGgcC
	sQpwECmzmZDu9k2YTcVvYe1seTlCAsQAXZNtcnHMek0Vwjjsm+RiKHeDcA3PW1Ag5lqd2B9NS+r
	TjPrsdz400G8+D/wZkiJCJ4hs+8axTDxdghySeqIX2NwWuPAYc6inLdbMpJ4N7Zl36kJX/gDF3d
	VM4he8/hTfdkrzXhxhjQBsl2pRD8eHfyex8gpkmqnALv0FirVYf15fIPBB7F8Hx9yjL3KN/0KTg
	=
X-Received: by 2002:a05:7300:4313:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-389fc92142amr9852296eec.8.1797320263782;
        Mon, 14 Dec 2026 23:37:43 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm2947444eec.10.2026.12.14.23.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:37:43 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Kyle Pepper <cochcoder@proton.me>
Subject: Re: [PATCH] Bluetooth: hci_sync: Unfiltered scan for peers outside resolving list
Date: Tue, 15 Dec 2026 07:37:25 +0000
Message-ID: <20261215073727.2005170-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204160231.855039-1-weihong.guan@gmail.com>
References: <20261204160231.855039-1-weihong.guan@gmail.com>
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

Hi Luiz,

Please drop this patch. As you suggested, the fix belonged in userspace:
BlueZ now sets the Address Resolution flag on bonded devices
(66f54eda3fcd, "device: Set Address Resolution on bonded devices",
thanks for applying it), so a bonded private peer gets into the
resolving list and the kernel needs no change.

Thanks,
Weihong
