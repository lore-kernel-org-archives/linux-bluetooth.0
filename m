Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350130;
	b=bfkyC0YYKBFesVqr6WwqGU992ZYubeg3cCeAwgJX38tgQf+GkVlD7s6LoK+7r/p6Q8gQ
	 UB4QfZwBUtZDtgQXGjuy/V+7gdjfEaZyI+4sAmJ/Ekz+/oSmoaXoE90Ci35yqiqSfegco
	 lDFnK7n0NvGxV3CtzTo5cBEc3jfai6EjSAmObwS//yF2Du/dTRA20pmyu6b6/4ZulEFLi
	 R0NaCSC8CDeNccga3KE5kgjTH4ZNL8/7SOJUTMmmkgkWwOXmMy2/9lDkNG9rcbKj4K4kk
	 tjYnGLBOMGQSFQkNZqwlTXDcxc25BpzoqK51RgjFUbg97gVni42T12xkGSjjyZIYbkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=CKjwGmALH6LKF1Z42k59RCoRsEZ1Ra1Vech7LxdQrns=;
	b=JsC/pAnxy8V4ZiWa/wpGdp4cWR9v9xd0pcZcUN4foqJJj19rnjQFSTixnMIZXgGnb3yb
	 4avsgx+xK2YtGLqDmK2xvpdt2rciMKBLn3tE09SiU/xnmndwFXv/bcuMkqLmOYoGusOHB
	 vvk6ZiGYi8fcPEL4XBP4ysySs1ycq8mjsrvq+HYZeIJMb70N4gk9WxEQqAdUe8gMyPdyv
	 EwVYrTHNyS3o76OPT01M2D4MJPOw6pULkSMijinkjZRRkM+cAGEQaGqgH38fPBCdn/sjc
	 Hl/bdA4UMrchzh8+FmPWLOcMox8AWSOEVGdefMjJS2wL/nqQB+K87CeTiMrSOZtbkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMESjt+Y;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25604606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 02:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25604606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMESjt+Y
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94a7badcc59so34611785a.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 18:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350129; x=1796954929; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CKjwGmALH6LKF1Z42k59RCoRsEZ1Ra1Vech7LxdQrns=;
        b=kMESjt+YpKnVHrcD4LbgPKZ2Wwjd529LtIMWoRzQxiPwCuzIrvm7RcBKbf5qkOZ3Xe
         b0g1m1FikHh5bfU3suSeYJ3c9LoWoe6UA8gbmN3eFf+muplrhyUSRTcHS42pU5KZRUjX
         GiRAcGRgn4iEIIqFJ45QDCC5j8mdKI14ellhL1zCknvjBJm4lMusvWLhQFO9KdkcHCEu
         ddr0qloDPizxkCCspcG3+ezIKTSzw7uDcQMtZyiIbJF4XozyZetSb0HBKveQDDT6RtfW
         C0C6pXguDWHcaYrsdZRbvC3iPY9T7YdY19FWddnGvswPz7A6cg95x230Q7ynediY2BIO
         MnHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350129; x=1796954929;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CKjwGmALH6LKF1Z42k59RCoRsEZ1Ra1Vech7LxdQrns=;
        b=jMJSALd4UiXfQx0yCPgOMGHd9BTc42mpVhFg4XQC+Jr5v3s7KojeY3xr/zIcw0H9cI
         aMi04I6TbQgjCrASbBz5h1Sc+YuSb9hrsAcQ3iC9FVXhzosclL1PKAQCxhOT1HW6cd6c
         ifkM8ttQGpr0UhFwtIjgVfpA1MNk8tvccGgdSJrj3ZIErr0KGKHr6q5IzsqNwY4NFztv
         EM2/Kc0rZopgv67U9QzobQ3B4F2erFjxrRKiQBH42tNjUSL9VDLoDe4TqFk5TVN1FzUB
         rY9o372+Y17XtGwdNEDiE5DfoqXJDu5Wl6UvrPHOT2WNlsX4vxv34AewFa3loAaY3IsP
         E5aQ==
X-Gm-Message-State: APuU4Z+wWtp22OaSA/UayQCbC9qLjwaaxjRFj3usSYaOt5bqvB34QEAf
	FNKkC4KntbnhLTyI1bezDMNGMZsPdsjzS7gD9ZgqnCZAgXa39mCurZKRVGhh/g==
X-Gm-Gg: AZFdTZfrPgu2ldKPDqdpIwmZezsZIe8OhbQ1JIkLx81AEjQOFDQOJSPXFdwiqt9qgeI
	ZFYLGeHiOU5uNCScoIr06UMbd10FBG/Kbec9wLyqa0vCunNST+9iBC6wEfWpHQ/fXGxvcAK9bue
	CsRaFdWwnAO0A3mdsSXdAkjKzMThFcz7pq86VSpZhDztWUcd02KQm2ZJxlZc+ZbrLcZ3q+qy8fc
	Dejcpljw/+W61uskwgHo+EVbjg6XvQDt6it2tn4AGFnG0FWVu/IlQJ5zQHxyqlZpWkJVhy023VV
	KTQlwM1EOV1aElAqmZYXkE8oomuTXd5FtYj7AQoh/yyYYxPFa8voS11gbb6WX4f2DehT1ZIWOtt
	VvvjxhC+56Y8hcz0mxhYTKc7Kiykat7AMmQOXC7LIye3uionodLYGxm2kr3POs7hy1bD6nyIkPl
	+2mdMUBOFWeaHwcI7OZk0c8AFbLTReVYzk6zoWBvIJx/Qh3LDOm97bHuj0q7aKOVrv0ItaMm6tt
	RHCBYZ7/Vg9pVpEKR0dLCSanCz5tS1k7QJRjbS6kMBE4ChqySR7hR+DC/iCF+vG
X-Received: by 2002:a05:620a:1330:b0:93f:1e3c:4a31 with SMTP id af79cd13be357-94a82f25937mr91254685a.61.1796350129179;
        Thu, 03 Dec 2026 18:08:49 -0800 (PST)
Received: from [172.17.0.2] ([172.206.29.200])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4ec81asm112537185a.29.2026.12.03.18.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:08:48 -0800 (PST)
Message-ID: <6b1220b0.82798886.e79f5.7ae1@mx.google.com>
Date: Thu, 03 Dec 2026 18:08:48 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1408038485796106411=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: [v17] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
In-Reply-To: <20261203183345.111691-1-cochcoder@proton.me>
References: <20261203183345.111691-1-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1408038485796106411==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1231005/

---Test result---

Test Summary:
CheckPatch                    PASS      0.66 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.31 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      23.14 seconds
CheckAllWarning               PASS      26.90 seconds
CheckSparse                   PASS      28.97 seconds
BuildKernel32                 PASS      23.68 seconds
CheckKernelLLVM               PASS      25.88 seconds
TestRunnerSetup               PASS      555.67 seconds
TestRunner_l2cap-tester       PASS      15.31 seconds
IncrementalBuild              PASS      22.35 seconds



https://github.com/bluez/bluetooth-next/pull/1281

---
Regards,
Linux Bluetooth


--===============1408038485796106411==--
