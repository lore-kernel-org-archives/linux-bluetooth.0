Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373118;
	b=gS3/UJqv9DsvgUx/7rewbOd8SFqRquRsJzgbAYaoI+srjYvCSTGdjv7Qg3Gh6qgRVY+e
	 U3vGQp11TJybJ/0oPIkEFhk6KR1aCih4jgq+WPu9VW64yYCQ2ItwUnK8LpXnK1wRwPb0u
	 d12eUozzGbgxk+OZf4pSShZGdyew4CmA1k6EIzyKnhLe0nvSkbb9DmxWcg59WEqxanWKf
	 eC58sXxptIlu1Ih1J26RY2HochDpF3cntB6qWlW+eqCzcymUWKN+rh7raQofhNevQzTrP
	 Vstacx+Y9yq6+PPRlenZquM0qE+EBiGrqwa8kw8tshpoWhGi48dR0WMXd0WX1zbLltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=tQs4RnTF2xp63eUJ1V3FubA5fW6jDqoWTlJJYZPv5fI=;
	b=Xnw+xYGMJArff/Eghez8IUFgz5xvbtAUaNoDVvx+ZllknyZqWgSHSKeRrFssJEbA78VK
	 uVT1/e0TI65vkq8fJ0TkUbG8t1UNmKxMfbgwG+4/yVVI75yeh3cbq3o7tXdYQtPLzDvXV
	 1K6w9FCSdhcJddamLJGdd7GCmgeF50qar6SxtrQ/Jeagqa8ceq9i0r0wuZF0B4GE1C7W9
	 HPA6wkIV6K8Y3GQF7c0Z7UHLL8EsVALHShHvcCddtN+Scqx/YrkBYC7io7bXqXBfjjdz1
	 WrBNI8edzt43s17KUasDTRDEBbFr4FOLb3Cu1ZxiNx59esZKSFEI5BaHH+Wo663SA0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJPF3cK2;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5EC606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 12:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CJPF3cK2
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-7321702c4f9so2576128eaf.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 04:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798373116; x=1798977916; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tQs4RnTF2xp63eUJ1V3FubA5fW6jDqoWTlJJYZPv5fI=;
        b=CJPF3cK208J/yI918D95nstMQBXkzMo1LFKi3CR1XgG7SA6C/pIjBRrNcxpg3Iuf0K
         2YSyoAA1sPJCIUH73rvK/f2v5skATwfagf4Elfy+u+eiNeT6jDlzakeTE1N3r3nujXgD
         xAmF6JoT4QCRwhka3aYqp2G6rjJPKJ2V6z/mHBPnSBX4gTNkKD+fEnC1KBfsBqp0e5zw
         HaRkwXXQGiPWc5sWgp9TYRIlltzJ0qK6sVq9amWX7TnsqYX/f02fJDC3C1XlnhWb4+b+
         oMVlrEsqVNuCFem+umyibT70QHuE3C0iW3/gpuXrWBogt4iH5n12gL0RcdRn7S9nanY1
         YaXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373116; x=1798977916;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tQs4RnTF2xp63eUJ1V3FubA5fW6jDqoWTlJJYZPv5fI=;
        b=xl1+cWSHs8ZkXcieLKGKtUlpuFiBHnmveF9mUhyCiQvzcxcxa+80myQE6lTVomWmGJ
         Y9JgZcKS7tIeL1ZoPUb0SIA1dai8F0Dox3cyvRKlG9mp7RWsiLguedBZt9RQ4v+xV3wX
         Iah4yHUuFMvHQ0TQdovUZr9vGzQV0VzaHcgJxYA7cj5XDD5IGiEDEwZj1tm+amoLgA4f
         YJd74nv8lg7jKiYKRwyl3sPLeWU19+ELrWsVZcnOXzfnWDjcZifrxEONh1G/pKCmB1ga
         6OY3ZvpEX75X4/IGrM89weJQvDo3FxBnmvGPBvLdDVibMKrDn73uxh6SijNT1uQlseOc
         Aoog==
X-Gm-Message-State: AB4q+uEavKW20IDlEiK1iml5M9CRXfEjWrg47n3M1NEyFAUaYL3ueA25
	TC5RiUyI2Cvs8pV+DG4AGapiA8VcH+RMZyiKGLhwr5EaVrI/xS89I3k+O7674w==
X-Gm-Gg: AZFdTZd6PQmbm8+nJSiiC21V9Ip2XHkFqIcJQDuadTEtwZ7e8Gk/OOAwvdbrfcmALR+
	6Gu7RVgTR7PIXfXpLJbfhOujZmnFvJ208RQ1ohD1avnwHZSi0yKSFSG5+/cxS6cgzO69Jcf2Xis
	eBsFrJM9P0iHsy6/XxIFbj2BwudIaV39wcD/t53RGmA+8nmzHeacVd6DQHaMIz4D1am3GJ6feEj
	hzt33wpQwGDb7jykBmfPdiw9F84Y2JFOc3EoMlQQ6Tapu1cc3bWGChfj/bURAFVT1E56xtw89t5
	htPzy+QNsx1U5B/pdPSGmycYPT6jpGtntgXP4tOJhgOFNxrSLw5h8xxjgflhvKaGZEj/tFN9pHd
	Wni2lFWPPLtrvuiB83UZw9TlzNdX4B3OOHnmoQ+nyiHgo0KO/XQ+pDbYjy/O0PDiwOBQAz+Gbr5
	TQ9JauMZEQRlaNzg4BYHv1HynWN8qXJcl0DTOsJ62IPedeBxbOsWV8t/EaQhIbzdcdQ53NGTDrE
	A6cL1fVPSgLX+nw34sAjJbSq7EpxdDRYT46//1mKCPfdrghsGHpwstkuT89y9bKZxg2d7VR0iug
	zhFhU3T+8g==
X-Received: by 2002:a05:6820:f034:b0:71f:b7e2:526e with SMTP id 006d021491bc7-73ac6583404mr10703401eaf.41.1798373115931;
        Sun, 27 Dec 2026 04:05:15 -0800 (PST)
Received: from [172.17.0.2] ([20.221.60.170])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60c2a91dsm17846798eaf.1.2026.12.27.04.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:05:15 -0800 (PST)
Message-ID: <6b30fefb.def8e1cc.f3bb9.1474@mx.google.com>
Date: Sun, 27 Dec 2026 04:05:15 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8529283058047817602=="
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
To: linux-bluetooth@vger.kernel.org, rudi@heitbaum.com
Subject: RE: [RESEND] Bluetooth: btsdio: Do not bind to non-removable BCM4359
In-Reply-To: <20261227062237.1160-1-rudi@heitbaum.com>
References: <20261227062237.1160-1-rudi@heitbaum.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8529283058047817602==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1254567/

---Test result---

Test Summary:
CheckPatch                    PASS      0.62 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.29 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      28.94 seconds
CheckAllWarning               PASS      32.61 seconds
CheckSparse                   PASS      34.39 seconds
BuildKernel32                 PASS      28.61 seconds
CheckKernelLLVM               PASS      30.38 seconds
TestRunnerSetup               PASS      671.11 seconds
IncrementalBuild              PASS      26.51 seconds



https://github.com/bluez/bluetooth-next/pull/1454

---
Regards,
Linux Bluetooth


--===============8529283058047817602==--
