Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871596;
	b=dHUrmuZNuRRWhLCG0h+7gjfLoQoeeD4SXz479yYTQpQ8auCkCLl4PtOK3YRUKvFoxgcO
	 Ctz7vOoglz65L3UX7mErcnnwmVAKmtKZ2KZFw8BDoBbEtzV3O/D8s1cyDGb0x161rH967
	 oLKJd7+ZYCVmAPuuu9DGKqbsOAjDO+xpOTZ8elnk9y06D9OaX8MaAkq3LImlVJpxaTQYk
	 jNfe9AkOCS0qWVyllkN5zC6VZv9wa1NiYhhFEZybJIKXQO+9RWGwyVPzgRsajB8FzhcaY
	 059JqfwaLCvD83SU/D1879eSX3LWYlBFaCimlFPlpw5qg9y83mcQ9OtQh1SPUw5xjwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=4hrtLDtYCHCoaySbWPJs7ewD9ULHE3edidA7EMekCWQ=;
	b=IQoz0Nd3hmNxfkjEybDdgTK566b+i/Q9JGJUtQP3+Pw7r7yqDPj4nrcWl2spEvhiKvpQ
	 K3bCIjhTWxFkaNHOzrIqrnWWUcKKnPaqXQF4dmJxBBbcVLO1lZJebdsZcXGUdp3ws1LN4
	 baz4P16AishUdy92LlVeLkErX3j2ymYRmXj8HRxlr7jQA9eFcjg92Z5yx9c3xQE4VDYda
	 fMx2YbHSK/NFIwTkGMrLHR8vPmnFAe5ECNVohFTzjI1klVJdcwll7k0B035xNrhs5XU53
	 sTbFqI6aFMbqCzqQ9B0o8d/P9x1WV7pCHgYj/C+ICSlqbIQTeLPafPa5p47YTTxeRWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RO8BBfE/";
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D0D606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 16:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RO8BBfE/
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-91c1f548f87so53079726d6.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 08:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871595; x=1798476395; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4hrtLDtYCHCoaySbWPJs7ewD9ULHE3edidA7EMekCWQ=;
        b=RO8BBfE/ZaYLb8ixe5b0f2naSlp8QzFrjA9G5cumxxi1pk6ZAQoAHPBiTcauxK69K9
         S8L5WpmwQIlL7FAHwa5D9m+lxn5eFRM5bbl2MPmUzI6tL6Hjuqx3OTtydhazjsqYyqsd
         PxRc6dpRomrPrZEYRDeMFZSQaM0bD43ynDASGp4Awhd9eQwXnIl2JfcKz8Pzfcl+Jq4I
         akXt+vPtiOIY+q4qAI0H3eUsRoY38BMISw8VZZd3N4ruSx58etYR4O47R1V93xNeZbGL
         omuCmWRHj9E9zK+yEIew9SAe9jZhild18TyyLMvNac2sklYmICz9xjm5BBpS8UVM1ZGL
         wv5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871595; x=1798476395;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4hrtLDtYCHCoaySbWPJs7ewD9ULHE3edidA7EMekCWQ=;
        b=O2dqvNyciQ0Skdd8IANU/pQp22F5N+ypCeozsGvIsQatWY7SkIXRpTlRmYCnmfzDdH
         n1zU3M9n57cMJxsiE8FgsbXGl07CcbyxueKjdq97c+SPu4H0Xl7XTbiriEgUggPFfJqc
         2GI8XTHD9oA6L19HOaI+CyazHqgla/vcSIJCnBjXY7ncUJBleYB0eD3YYnxsc9BkrYKB
         EZYdA9IPcKPhKXXH4j3fCIcDjcqipyzHDhTegRS1D7J0jahkjSWUvXHCBDQ2oYuVd5PI
         2QoU/qRCnq7wmee9P4v9VljRkjOi2XonDxlYceOssRsPRB4F9PSVYFg9af0GOG6lezSN
         LdUA==
X-Gm-Message-State: AB4q+uEqC25uGOw7ZUMqTXLL0uf+h3WUMxseokyJo1YxFutAD9KBIAw3
	+H6vJdHJvJ47xZ55r5PKv4dMjd398sacctb2Y/CJBCdtB9Leay6wglKpjg68Yw==
X-Gm-Gg: AZFdTZceUkHBZDyGV5IUJwuFy6+DurzezSFMd4HeBTYEia6kWm/u4bvW92dKSOoo1WT
	XMHCTHbm80MwaUEWiwaiREMIwEytTjDh2MOWjl3kzrcOBi+IEU2lcOctk4WIVNcFXHhv/kVXlwW
	Iwm6y57fJjNSvPEhCze9hVFUb1HQI0EtxIImPgOItLTTCYtGPckaUFuwcBw5k6wEVdRY9GkegB0
	F9/pUNzO3xMO/sBDFgfJuokI4Z32h240qyoXBh9g0ZQfXR1Q1kjPFeAeHel+4KQ9brjGWqyuvOz
	tYaeVh8kAH5TBoNIKh8VNsuNjMqdn6m4xZgnLOahe4b4knvFLm5UZJ0dhcOTIbdPqpWKl/UXHjp
	TN36DlxFKYLjLPaYoF3dSwX+Knl9O97THpg54+9M1lQhFJhymrvzTT6+rV9p2n7fSBsn70HJeHM
	fWsrN8/snO42c+6TvRf7dbLNuJTVWZGviD0Jo163Ozi68GH5Ki0PLbhLHxkAlusL8szM6pXjbSW
	VO2wHgFkqAnvKe08fmBlMroH425D9inYk18236GH4oxoNFEGHc6GcGfH/KfVdENBMOoDl8VmBsU
	LWACYbO7ACHQAArpqWBc9K7zDBipVOEj
X-Received: by 2002:a05:6214:1d28:b0:924:99c3:b31a with SMTP id 6a1803df08f44-92499c3b4e2mr28043886d6.9.1797871594723;
        Mon, 21 Dec 2026 08:46:34 -0800 (PST)
Received: from [172.17.0.2] ([172.174.199.225])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40781sm57236916d6.38.2026.12.21.08.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:46:34 -0800 (PST)
Message-ID: <6b2957ea.ea38d9df.3a833b.ae32@mx.google.com>
Date: Mon, 21 Dec 2026 08:46:34 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============9052274774505460646=="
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
To: linux-bluetooth@vger.kernel.org, jakob1379@gmail.com
Subject: RE: [BlueZ,RESEND] avdtp: Fix rejected Close dropping A2DP
In-Reply-To: <20261221093443.1228933-1-jakob1379@gmail.com>
References: <20261221093443.1228933-1-jakob1379@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============9052274774505460646==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1250118/

---Test result---

Test Summary:
CheckPatch                    PASS      0.50 seconds
GitLint                       PASS      0.34 seconds
BuildEll                      PASS      20.34 seconds
BluezMake                     PASS      316.67 seconds
MakeCheck                     PASS      3.73 seconds
MakeDistcheck                 PASS      149.58 seconds
CheckValgrind                 PASS      162.57 seconds
CheckSmatch                   PASS      323.05 seconds
bluezmakeextell               PASS      101.86 seconds
TestFunctional                PASS      1876.70 seconds
IncrementalBuild              PASS      323.41 seconds
ScanBuild                     PASS      1243.88 seconds



https://github.com/bluez/bluez/pull/3083

---
Regards,
Linux Bluetooth


--===============9052274774505460646==--
