Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049069;
	b=HCU550nzu8z9Lu6R6K0ijLSLFlYBsYJHQh2RSTjRhWtBqMu2yugDEFFN5Qjbi+28CmLQ
	 cthnWTdYvitVyUXIzr2t7PiPxq7umcYSIVgcQkK6csoQFRPbKDYqwCAR/mV7pmgmXjvW+
	 e7wu3Ga9jv2Hf9mxX76z0KJzc7ApqFbiJAX5q0gbl41zaoChY1EOo6IEaMOlPg8MJGAUh
	 SlLgengCeI2Js7yQmTR2x/3LiiU+20arFVujGZKCWdbWj0KWmmddPTS7u1s6DqbmQV1uu
	 CR9PaZUVrCDmJLWzc+oNNXV+dWKbPGmSQTNU4MFZpf63zJI8nC7Zcfv5baaWamqHxrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=OZPLrn9PWY/XyF9CgULYtjk1/6OED3o1Qzwaylom3Lg=;
	b=ab5JBg+S1iaarkZHctNf8tF7Bd213Kl4cO4ZNHn17KaH6P9UnM1+hoBi2vhir8jbZB0w
	 MD4ShZ++VNIwdnxlgLMzdB5Nql3xtZg7J2lpP/uKK6V0ZjTrJMUfr6QaclOa+ko+/HHA+
	 /s69UnlFWPlk6P7HQ0QdC1SUFxTlcLmOtJ9acIxfWsmeLilCSrMz9NWw3W3zizz2THUOC
	 m9S/3wZspCYmMaERr1exuwDizqWmC7pwKRKYWfkhKy6rx4Fmpi2GgSa0qxYWhLsTfa3JK
	 k/85xGcTW1L36UVEhHtPbXTdTH4TQQvHTABkZOxA7zna8QdT9fdMz9XHYbIcLkNFlxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oavCLfFM;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BD4606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 04:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BD4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oavCLfFM
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4f4095a7aso14671737b3.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 20:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797049068; x=1797653868; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OZPLrn9PWY/XyF9CgULYtjk1/6OED3o1Qzwaylom3Lg=;
        b=oavCLfFMn5KdnwCBMljlJkSyvM+gXA4dO3I2SNG0UO/zeuC6EVm/JFTSna6CUrLjJ1
         Wk6JtX0hsCVh0eNQUKwf4Cecb06yzenIcL14mDYRqgUuXE6f9ZfkjX73hxnDzZboZU2h
         iNTl3LBG+fGMLHJ1R15qpnJ+AbhQyeDFpG3+khIoiXj9hQ7ZX4Cs7By+ko18fVcH6sAx
         ttL73GOFNU1IdBuzqEQ6h2IAGnI0rIfY6qr8Fxl+cIIfDnP36lUH9OfdY6l6hklDOJuA
         GJKuINnh36Vpsx6Li4Jk8cjteZ5bWfS17hYtuNBTiiUdtkoIVVq0cZuLrQSht60I6HMI
         2Lbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049068; x=1797653868;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OZPLrn9PWY/XyF9CgULYtjk1/6OED3o1Qzwaylom3Lg=;
        b=PF1aLZC1uZTDFwm2pGlY0PeMXdqmDZPE8NRJ5UfzxckVTe3B0uyETA2HcwXVdW65ik
         T9isZJvXbH+xyDVrEOrryUNUiAI78VC4+wp4CdqIdN3KN9JuaOOcJDIXlb1NvhIKVSC8
         GWHM9cf97DJYxAD+NqXgoAkmn7uwZENEfvUE+i8n/16M/dgaZV9aZT4e0zwpeerYD5BO
         ooXoXBPrKZFvoC3jRKMUb7lGGp+ViM/rEQNg3yBY2GyTBlsfpHxGKRfunYaGYwKdmcc9
         8digemrCQP6z0s5oHTd4kQIwGnfGk3KI0fFRcvL62E15Tt66whifeF5pLPCNwyuQA4hX
         gNWg==
X-Gm-Message-State: AB4q+uHFcPVGA6NLcWUw/l08vsL/enSYx0HftjJ5bMd8RLuPbbq1jY0W
	FpK7YbWUDsepY2FpCvOsYM9NIm7yTrTwUno2naja0mYFsro8zOaJx508FURQsdHxGe8=
X-Gm-Gg: AZFdTZcv3dbOZG7Bksn0bjLhwQxO+yfb/DK+d5VbvIPxdJ07EVcsP+dqVjZlUfpj3rr
	T/4pMVaNe6gzpG0M7vaarcTJzKL//v1A5hBCr0ej0uxbqmfYYWWY4uvMBtIzmg1XglV+0O858E3
	Z1BB86HxejkAnq5ztv+d9KDCp53YHAg39yNyxSIfqIFoFOEmQXZTMjw+z2xy6kZOl/7VzlaJiSQ
	Qe2NSGxmnN0iI8JI67gMqCyBPR2MzyDy3JAgPJpkfs5ENcnDy1eJbvKPxWHOWT8XpGBSphkeKXu
	p/uPSfrqEoa2mJIsG6aieyycPq/gpXMdGlW9Hw2TojFLkXu4RdJopiY+i1O2UA34YHOpnercIHr
	/29W/Q5/Z5CYGvjYNJSC+ioXD1oKzPq5xKUYqMYbhSWlTlvUpU0kE2gq3Coipkp5/szklRtwPOx
	tI29D9IC1SMjOKxmfitpWGBfh8hDgNYhekZeJupuJFagu7elp0MpZNpAzKHJvCKhUh4fKRAVKA+
	O0G9j4iAPxYzfJhYC/mGXLly6NlwaCsG5aVGWi2OKD2zfScKOOGE9npGRtds8Q=
X-Received: by 2002:a05:690c:6e84:b0:8b5:b0f8:7d2 with SMTP id 00721157ae682-8b77275d87bmr3035387b3.28.1797049068296;
        Fri, 11 Dec 2026 20:17:48 -0800 (PST)
Received: from [172.17.0.2] ([134.138.45.52])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb683e4sm19255887b3.12.2026.12.11.20.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:17:47 -0800 (PST)
Message-ID: <6b1ccaeb.e9c00132.3460bd.3ade@mx.google.com>
Date: Fri, 11 Dec 2026 20:17:47 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3784640413961045563=="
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
Subject: RE: [v13,1/3] Bluetooth: btintel_pcie: Fix recovery from a failed reset
In-Reply-To: <20261211202238.46312-1-luiz.dentz@gmail.com>
References: <20261211202238.46312-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3784640413961045563==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240421/

---Test result---

Test Summary:
CheckPatch                    PASS      3.72 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.91 seconds
SubjectPrefix                 PASS      0.36 seconds
BuildKernel                   PASS      28.00 seconds
CheckAllWarning               PASS      31.57 seconds
CheckSparse                   PASS      33.40 seconds
BuildKernel32                 PASS      27.51 seconds
CheckKernelLLVM               PASS      27.55 seconds
TestRunnerSetup               PASS      650.99 seconds
IncrementalBuild              PASS      30.38 seconds



https://github.com/bluez/bluetooth-next/pull/1353

---
Regards,
Linux Bluetooth


--===============3784640413961045563==--
