Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352359;
	b=nIfoL88oOFnNZRcF9WQyIRVwkVu+JCwe8K1REDiwoWD4SPE79xySlBYXzPkxyxWPxAIk
	 RfdrjqeTH3OHnQQC50IvdWwU/KRvaRsxNXZVOlVYQUtKNCROv1or3QY7IaA09pSYGwVmO
	 +GhcCH53QEOss6Bg6UEiOxDQbqNHqaovT1F0yEmDoqM1735J7IzQkWlmMbb5a/Ji8REfO
	 dnOi5m1IPZNYNG3ZX6YMo23tsV2/2ZWEt8dQINvzjTidpGZc4akDccPdh3XjiKunzfkgD
	 EERKe13rAZJtvV1skmIKdbI8AP2elTYd85y9RfMurGfCsS3vv85RwniDHjKBHJ6sUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=drui/5wvyqmmXgj6QzsVXvFhPXtt3Rdd+oM5yDgJcug=;
	b=AMcjLc57mcQ7XM82caNjawxxwD6MSrhTSzgmuEEeoco062SSllOoc7ucs//cYP/WJ6df
	 sYhiuUTE68U27YyBQ9a4+19m9Ba8iu7ozTNi46qoRLuW+PhOZVSTsurDc2KU+UC0TFHcn
	 joV0tnTIM6p6vKCmdE0nalqRFqIrKaD5VmQuw4rWqERhQmQb61qbYYeyE6Wwfev7Uaj3D
	 UBOcbC84bogmPxsCuQYKm4MwzPa4CxJFXj0txR/AHlAVOCshJvNuIBSWKefSDa1fX0ql8
	 nHcG/mVUzHuNWijBJeXq6Jy5ZyVR6otP4npaYUAmoiRbPiRKsCnX3nrAqiJJTX1/H0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJrt9sNw;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3A3606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 16:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJrt9sNw
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso372321fac.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352358; x=1797957158; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=drui/5wvyqmmXgj6QzsVXvFhPXtt3Rdd+oM5yDgJcug=;
        b=jJrt9sNwSFQ/5M1+SPZdzR7DK4wIIO/a4Rc/yWPuJ2l/I3uaV7nLEBh4P3oXX1pYA/
         GgyvEfzWqm3xWYx6pjf+rQjVzB6WlTJ2rZjQEG6LTtS4AcwuG7qaw5D7677vjbI4UcId
         LxGNYljktuPjpAP/8dIRlXfY6BVXpEV0asN5z5g3ijh1s+ZyxSpi+pspizqqHvFwRIg2
         zGG4tTCDOwAWr4oYFeNwT9U+/LGJfvj057VtemE/U/nhJVKfGMgcW2CZhmv9UB3J9fFg
         nqQAqo0I7fCAAqjPrIowIlUGtuLtly1uEIlrw/CXMwG7mOC9lXHaa5VGtbJuBAu0SZoU
         WNjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352358; x=1797957158;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=drui/5wvyqmmXgj6QzsVXvFhPXtt3Rdd+oM5yDgJcug=;
        b=Epr5zk7RMSCR1ix7uMvK8c3RRnLFS8+PPUGHVnKCO7LgLf9c4fRmxfHQVBkD2Regfv
         MqbvEqEx2Z0EH4F7hz5zvsTvYiCAoFAHWsxqTBuWgVgUUIc6NrWw9OgslOjbAjLmWfkO
         2F7cWsbYmXD5bdBc0ARlHBUGJ0WFReu+aGI9CJtzLgmeIDTI0vXN6j+I8vsSX2Gd3zTG
         wsTNHm/LOsZXLdhdzz3p4nDlOGi96+F2d9SptlrbcHj6CoI2QIog4th0cbz17e38YtZq
         ytmJrZ+uR8M8ceelGuRe8JCO4lUe0XL8+7rPUiSwE/bEmaCqXmihiF9Bd59iN/Cksiqe
         qe8w==
X-Gm-Message-State: AB4q+uFuZCKa7I/waIX9810wqb6PB4bWlDFDOUr18VGfWlQo5bl8sFlP
	+1UUU8in9jA7JCBWRM1XYcfYM+qOf9tZZDfY04Ag7B74zwimGFJkW25aguIJdw==
X-Gm-Gg: AZFdTZeNih1mProHgjWf1lrGx8YP0ErQpPHHdDBEza7NxQnmh3c9YjWwOXUT6Oi8iDR
	UuuhA6v/HiXFI3DVVrSNBb84llAzCeDdnphhYjSh4tbHs3CqngAdTF8xpE+i1M7HAxJY494t1lu
	Mn7+VUnqThf8v47A/5wm8uqL/u0y+IXuPIwXPA+2FTkQsJOkgN7fIh5Doxixsaa+lkK01laesgS
	E8PtrjD8B8aZrzFRLMm/a0kRGZ1tYecnHL75IgF0N2Db6IjGBDaSiY5UbfPFJdFApoWL0EWolfx
	DAiYkpQgCSply2i7BXqYS2xs9JpZ8YQq95WVKlKHFaYDZ6+hw5gyprqW+7DbfUcofO99rumLbI7
	ZSlVbkhWZh/dqav1COqTZqHffUJSUDy5dN3XSYjPPsafHPXGzHsdpkNMiTqwoBsPHtIjKx6b4C5
	yjXp7okqBXWoivYPkAT0f5W3pjmEvy/ndAqpzUNvu6DfBiEiltddtufQee94bo9Ql5rSe40BgwN
	dOwjqIVtW3RKEYts4LOkZx+Kh+saA3SWDBksOQS4WFDDCpXYiW84RId8gpOY0yM
X-Received: by 2002:a05:6870:1d0:b0:475:e2e9:4f4b with SMTP id 586e51a60fabf-508c37fca49mr41625fac.25.1797352358436;
        Tue, 15 Dec 2026 08:32:38 -0800 (PST)
Received: from [172.17.0.2] ([172.134.220.7])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5083886ea2bsm601649fac.16.2026.12.15.08.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:32:37 -0800 (PST)
Message-ID: <6b216ba5.02d28638.92974.4f0b@mx.google.com>
Date: Tue, 15 Dec 2026 08:32:37 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6674644343562427255=="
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
To: linux-bluetooth@vger.kernel.org, frederic.danis@collabora.com
Subject: RE: client/btpclient: Security Level reporting
In-Reply-To: <20261215072849.2932468-2-frederic.danis@collabora.com>
References: <20261215072849.2932468-2-frederic.danis@collabora.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6674644343562427255==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243862/

---Test result---

Test Summary:
CheckPatch                    PASS      1.73 seconds
GitLint                       PASS      1.25 seconds
BuildEll                      PASS      14.83 seconds
BluezMake                     PASS      208.95 seconds
MakeCheck                     PASS      13.45 seconds
MakeDistcheck                 PASS      115.12 seconds
CheckValgrind                 PASS      246.79 seconds
CheckSmatch                   PASS      192.36 seconds
bluezmakeextell               PASS      66.09 seconds
TestFunctional                PASS      1250.59 seconds
IncrementalBuild              PASS      199.38 seconds
ScanBuild                     WARNING   665.49 seconds

Details
##############################
Test: ScanBuild - WARNING
Desc: Run Scan Build
Output:
tools/btgatt-server.c:1204:2: warning: Value stored to 'argv' is never read [deadcode.DeadStores]
tools/btgatt-client.c:1822:2: warning: Value stored to 'argv' is never read [deadcode.DeadStores]
 1204 |         argv -= optind;
 1822 |         argv += optind;
      |         ^       ~~~~~~
      |         ^       ~~~~~~
1 warning generated.



https://github.com/bluez/bluez/pull/3053

---
Regards,
Linux Bluetooth


--===============6674644343562427255==--
