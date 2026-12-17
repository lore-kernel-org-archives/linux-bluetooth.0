Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524309;
	b=rcKcXh66wQLY18x1wKQDQqSYqBFSLn9uYxMPkoBPK4zSUoUqWj1DKmQlLUamVcW2kB1n
	 iGFVginU8NK7bDu6APYtmfB1IxIKY3b2HEE9/OxPgkBLl8Gr6zdPRYnnqw0rzd7p8j+7d
	 6HUmIDD0t9A+PMvp+WVM5PcQQpYJN/41FXbZf8HvwU/qI/fPWXhyyNb7KKR7XSRbeOEHM
	 VFdDCrL4xJDsBdRwciDqHqgHEhEUjIG3hoO7yZ28XpUM67jcfLu1phMUqkmXfk/5OaY1H
	 pcRKwleD9IaiL0V5kZpPz2Mawo+RTpFEHyofaOcRwFW1SU/dzTpMhlwigdTlkC6NAWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=fFA9NVIIYrLpYKkwuq31Wa5DDW2BzC4vjR+xDvH9QEY=;
	b=yXXQ4UMwiGmmf1QJ9Yt37hG50ZGyik0i7aKgye+B9tkttVKeEdpPGMFPW+PTW/+4qN4V
	 Ed9njowROwlrhYbDOP2zAz30d/nW+1M1QshO/hke88pFoo6Nrk7rf2I36R8VE7epr4Qk5
	 E6Bl2QTkJYlFPeFu2OZSL+FE4POJkpGgz8K1ORD5acjONT4wElTjElPt0kgi12ne49qKx
	 2E//9xKAPb0FVoBR3ahnYFlrPqC5qYY02JJOcKk1/zyJqcDdIT0Xpox1r79KCgTR67Inv
	 g6+ir+64AlHpUA0EmCozrtmZ4Zrn5iJNvLjhG1jkopv4Wmx9zdIw24jKy4sIJh9E1xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFSxQ38q;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D10606A323
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D10606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFSxQ38q
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso1567266eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524308; x=1798129108; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fFA9NVIIYrLpYKkwuq31Wa5DDW2BzC4vjR+xDvH9QEY=;
        b=qFSxQ38qb4YaLvmR/yM1BJ4C1TwTUnO3sLYS+rmLihjkhIlP5NIkp4Jv6qS4q4S6ym
         qzisLNmxpWLw4HqNDxYTHv+Sl5hdrkiQMRiJRN+SvMay6x+14mpnj3XaReg13qgJoHM/
         TiSNIg1hYyB1DYA0r+fKEFRXlxnDn0lA2i74xxtdv+CfYs9N33ogkSM/W6J7HZg6sjuG
         H4vEsWybBxsfnm4ktYeqEoklYhLKa0PA32i92Qbeeyl07ww4QSxJAsqz/dFuG70Nyeth
         pVGxgGLWShXilicOUmaRVHQdaM2dBzmzuKUiTbSiVtJCFQBSzM7Zc/CCaBAuiw2hOS5o
         gg0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524308; x=1798129108;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fFA9NVIIYrLpYKkwuq31Wa5DDW2BzC4vjR+xDvH9QEY=;
        b=Z3QHUWmo6qmBjJLy4HsXHgQymGOysr4KuxZ52ukUZaKNVcHCvkmIncXQsvBHu66IPq
         Om06CQpphj5e2MT1X4fyoQjicfFOsxsrzLMzLx+kWUrlM/+nmPGfGZh7IVy3VWEQ9GSd
         h8s6LzjHpobTBjUOnMgZ+v0fwjphns8bAJ3xtOaFcETZTlZnBfiUftdrCDbRxdVtoqCp
         arcmhdlwcGlfYsrU7yUzZgkD7YhAQh51uzILm259O6IKWm03lX7oKclgr3Ly8+x/XxuO
         3nqxiKTc2pEDiEIbU3Z6hhJr1iqAODqP5YkuGQZQZkPeLKxbhuXMQ2N0Ixe1vHrUwP49
         A/nA==
X-Gm-Message-State: AB4q+uEDtTSLjvoV736iu4ptoO3/eM04VeWvkG2VFSddCDpPNjsq69Ll
	wEXhzoB6YYMWmWm48iLWxbqjuGR1EWUN530nnM0XnkFdN5pSuTRtCNTVtHd5fA==
X-Gm-Gg: AZFdTZdYpXASuTILZIEdXlCgb8n1Dg3f47NnO34X0M73uE+4aLd6YPhicNSBrGyiNPs
	DKG5l+dgFRhkaATYh587Wwfupoyr4tzdlFbHzx76rFQa9RXKLF72QR49qjMQUJAePL0U/s+OSnq
	Bakt4SsKdU7xV+OOE/E4BcL4FuByOXvjm5wKz9Nzd4GCF2QsltNXnAmjAjd0IK37EUSr143aE+2
	IqXlCxA58M+tjCZmcYNqtzPR2XFidtsUiE5yD7bCyqaY8fTZQhz/fTMaJkkBbo7mN0r9ycpUzpW
	j9Gur49ZO1KfxmNF16KWYEMM+Jk5I2XU/VMzU56JZKAeNQTy4CdzxHxK+ueRnITx7gbRQaO0OK0
	ewifJrPExLVy69AGFurem8vwOAxxDR/JQpwuKimN3G/IwCBDcz+UMPOHWPpvMn/wExiNSYy0423
	Oy1MgihPtnGaycGWOf0Nf10A884az31Bqn9G/9h/42l9iswIoQxjM9KY69whpB3cQKv9lhn16Wm
	46HDAHQF2elvrQT86sejv3Qi17G7xWcl0vL4fGJ+FYITMxFERfyN8NsEuptgz6pPEGd/fAGG4S/
	z4QqQahg1w==
X-Received: by 2002:a05:7300:fd16:b0:38a:41c3:a969 with SMTP id 5a478bee46e88-38a72613cc5mr2468336eec.19.1797524308264;
        Thu, 17 Dec 2026 08:18:28 -0800 (PST)
Received: from [172.17.0.2] ([57.151.128.249])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm20315456eec.12.2026.12.17.08.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:18:27 -0800 (PST)
Message-ID: <6b240b53.c4efa647.11aef8.3de5@mx.google.com>
Date: Thu, 17 Dec 2026 08:18:27 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1417856262849346255=="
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
To: linux-bluetooth@vger.kernel.org, shawnq1@163.com
Subject: RE: Bluetooth: l2cap: drop empty ECRED continuations
In-Reply-To: <20261217145604.3923439-1-shawnq1@163.com>
References: <20261217145604.3923439-1-shawnq1@163.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1417856262849346255==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1246848/

---Test result---

Test Summary:
CheckPatch                    PASS      0.67 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.27 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      29.99 seconds
CheckAllWarning               PASS      34.08 seconds
CheckSparse                   PASS      37.04 seconds
BuildKernel32                 PASS      30.02 seconds
CheckKernelLLVM               PASS      31.23 seconds
TestRunnerSetup               PASS      713.97 seconds
TestRunner_l2cap-tester       PASS      15.30 seconds
IncrementalBuild              PASS      28.71 seconds



https://github.com/bluez/bluetooth-next/pull/1404

---
Regards,
Linux Bluetooth


--===============1417856262849346255==--
