Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720078;
	b=lABNxmJNohEJNqJt/ilGDPKm+zMB6kHZd9g+sABGjUzIiC355/UZ+Yxbk2JvwzkhC1LU
	 P3owoobX+Sue22U1ZuOuZx45vZtR51Li2Qr0Z7zSua6LQK1tKJ4Nz7dH6PIs273eyqqzM
	 hKOJsRUpndy277u/uUCCeVhLpbkiwMCV6bAtm1pJEdeYTVRwaAAQKcF+XI/y3TzA0DeKw
	 liw4K5OPyKr4KL5/kG4+//iM7A7CS3YeTJVdVZsuWLLYMlFHSrqw+L7Rs32EK9lqQx1be
	 dl/eGsuuRCFRYd9kRe63ig+BKBZdqkQ7Zai75jOeyvu3BWnQlcdzobMxuieYOu3p0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=mMt3dh6iJ9Wk4CD9D88xoCafrFKMtnW+SC/l5Lty9ys=;
	b=NMIYIhElqpF/NElV/SzKOn2v2wAHIO0vnuNBTwoZDb3Ffyxf7h0+jSGEtJNqPKPDEYRO
	 L+lLpMVqRwQpDUebu93BqhF/JseMKTwsdCshOc1Ls5dS3En7d5Ed5/XocWtoWc05W4wjb
	 XgCWN16MPrYrmYZ9QaJL6Op8LzBM3Z9nqrJWGal+ciUyuoWE0fPDuyLiJNCicHxu/hy08
	 ghvy4w7TgmcIUz4/ctodFphPG9i8Q8gBE3K7B1s9g92dlkfxCv4KPl/xndzD+XYNo3o8w
	 FAKNeAcISOaxZ6OxWw6F0tJLHCspqCgwluVhJUgRC9CtqqXHGq8hr8ruKik58nF/fzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZTYQgp9s;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D22606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 12:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6D22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZTYQgp9s
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9248f394562so94087566d6.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 04:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798720077; x=1799324877; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mMt3dh6iJ9Wk4CD9D88xoCafrFKMtnW+SC/l5Lty9ys=;
        b=ZTYQgp9sKEhAkUOUn2YTToKv6uifaeSw0+HCX4dTnXNKVdqKPh96q1dTH4yhfOkhH2
         uduIlAeImIBnkFhdHOEhq3bpp7h67DNT3znkGR0aeXf9AwOt5nmrcQDK5uJGrNRlsYB2
         rde10FL7PgoGATCuXvpiLFJN3Hm6zQZ/3rl/P+3wjKFPhzfdatsl+R6lflcj4+BIXPWL
         jSKohr+k26xIf4qLqRffQINnabSiAh1vEBt84MxgYgiiBORkBdOpY1kASoOX7P+b9Nw4
         izE8O2wJq5MyJw7j5ub8Bc+npzWDOw/KPYGXmHBOPjFPD1LcTxdofIDZRrbzjomKxn51
         LmFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720077; x=1799324877;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mMt3dh6iJ9Wk4CD9D88xoCafrFKMtnW+SC/l5Lty9ys=;
        b=sE66gTy68lyr8UWe3wqSikMzY+dbcmsLw0tUJrtQ5tR5dEeSfi3h0A4SlYks51i/cm
         Uw5jtedwRzK/AdfEa/hzCxB3sC9r18sEK4sPwifp2+r9Hz1vn/I+oVi0ezSAFgQww3Bl
         6uI7SOO8UN+MG9EidVq92cjyuesljsUo8lAwpc421/nxJ7sz88IrITIN14pnzbpaJ59s
         DTCiubMDOx0DYhl6vxDVWPDWQu2vNzgPJcjLzqByGx8ZqF9/LeEj//qjVww5t+mV6Hqk
         mknopu26ton9lu25jYIpf2O/rJpR2qYeAkWpx2Ltj4FL3k02FvisrHUWDJMgzYWY6RmS
         1rgA==
X-Gm-Message-State: AB4q+uF8Lq7C4hsegaRJ3OEJLxqKGIe/Af+ZnKRD4GBDexoOowwWdAV8
	L0bxjG9YdITUdxtQBzwsYEcj47TbYSvGodj2M0wT8pXegL8vFqX8eiElqDX/OA==
X-Gm-Gg: AZFdTZeTr4nL8Dfz0WRpXZghKIFdJfo92Vnnb+SIhehtHHPTfvu1ony2s6dlb34yUC2
	mW3/ZbedcNHQLm0wUiyBZFOO+ycOt+Bew0GVNG+n0MivZGpfAi1t0hTnQP9C7V0BRNc93J8xI3f
	i9ePCZ03mS5OsgfWn8cPjCKgCeknguavW0gMLS/LPhQ8KcfdH3GTDNke1wycXIlRVARRxAtjoUf
	idNj8GdvLKtEOt21wJwiKmobor6wjZfXlKM6RLuVwqAgeElylSo+SfxIDncZ7+KDUfQ+6SpPDFn
	tfwDKZZz4Eyop+xJbbGHjZ0Md+6FUEyL7eNSH5wVjUwQGV0EvUEXYuVu9/7xW3YbRpoZR6g33PF
	eLFqf/sv9Ihcd41fPX7L0dUu/q+TsUKBdEVlpnh/1ozbX3595nsccA0vscLaI5m0fe61aCjnF3J
	MLZtV/5I5Pj7Lwa/uSaz1E5SD0WuAXzTFtqnnX1UMBCaxREDdvNndV/NnEMEXWuhJai0N3i/jCq
	i6q6TfskAO1YQ7vX03RbrpCUQuGrrsb6y8duv50BYry82Bo5CfxgaXBki1bAo3zR6KFM0LSA1cj
	qqPAtb9t
X-Received: by 2002:a05:6214:d02:b0:926:5e7d:3784 with SMTP id 6a1803df08f44-9265e7d38e5mr379028316d6.41.1798720076668;
        Thu, 31 Dec 2026 04:27:56 -0800 (PST)
Received: from [172.17.0.2] ([172.208.94.36])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm176103766d6.11.2026.12.31.04.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:27:56 -0800 (PST)
Message-ID: <6b364a4c.ff41912a.87ffc.5b73@mx.google.com>
Date: Thu, 31 Dec 2026 04:27:56 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2557076430246616229=="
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
To: linux-bluetooth@vger.kernel.org, dan@pereq.eu
Subject: RE: Bluetooth: L2CAP: Fix socket refcount leak in l2cap_sock_shutdown()
In-Reply-To: <azYjOs5WggLXukit@stanley.mountain>
References: <azYjOs5WggLXukit@stanley.mountain>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2557076430246616229==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257738/

---Test result---

Test Summary:
CheckPatch                    PASS      0.74 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.32 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      30.56 seconds
CheckAllWarning               PASS      35.37 seconds
CheckSparse                   PASS      38.12 seconds
BuildKernel32                 PASS      30.78 seconds
CheckKernelLLVM               PASS      32.64 seconds
TestRunnerSetup               PASS      751.57 seconds
TestRunner_l2cap-tester       PASS      15.35 seconds
IncrementalBuild              PASS      29.18 seconds



https://github.com/bluez/bluetooth-next/pull/1482

---
Regards,
Linux Bluetooth


--===============2557076430246616229==--
