Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324129;
	b=LCUJ1aYoxytvme6p9E5z3nlIxS/e0whqltTqmAh/Umfn0+ooQRIs+VxSR9OGoCv2i7MG
	 U5cn1X+UP73p5jWZe6UZxgsEi7A9zIap1sMtrrX0+RxHhZZWaqwIkDEmfUwULOt127E1c
	 nV5W9/qsReK40CDsdV9rTwl9f3TR8MIKMwtRYOO/UmFe3xFHSFqvmuro8TpYdVZxZ/s5Y
	 J7AZ/x/BbG9G4gagOT4zeM+cDz8Yk823xvXyj8SoEmUdek0XZfJeOvBm+K/2nNxXND0Gk
	 8X0J26yKI8rx8QZqjp7my2i2HdYDxJhulfCEVkvyCNdT2JlmGLgesVQ8QYq4tnbs4OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=GIJeRMTd0ls3DdqACBpeoBGC/9pBz2RnXR7QXZ5Oa2s=;
	b=CNxQsGvBkkPAKqLUQn1n0RtW16SZMuuxe33LtBzKA8gJKRZKdItmXIoO9armwiJkYADU
	 0H52Xq+VtEsPpE93MGQMlwqm/M5ebJss8cIuR27j6mr0YLbJeWgkSAve7eluVQ2YNRnTJ
	 kgG72H+cwMsk4Y4qaMFeqaPJebV+lQkvYWv8De9KkPhVxs0fnJNDFFlQR5u9slm7BjPKJ
	 LjVSn9uM0aSf0ftmjbIscY9XRFtni9ZszdBj23WexEWLzz05665g6E+pqaaLFn77Ky1+3
	 scoCe0QCW9YDBt7OBplUqnRL0SPopn2/SA2YWE7LZnC8MZSC7HpqVKh5PWcnDJJddrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnVwuhWf;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4CF606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnVwuhWf
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f052ae3c86so2788875ad.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 00:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324128; x=1797928928; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GIJeRMTd0ls3DdqACBpeoBGC/9pBz2RnXR7QXZ5Oa2s=;
        b=cnVwuhWfUehw/LePfjp0UBHDxDSdVAytP9ZA8lliOm9JubkkPW60CsxC34gm3jn1JA
         D8G3r/qUCJlDGv0nttSc0b+k6tSZtAaaT0Y7D1esE7tauoIitX+Xb8Vyx8VP8CXj9fAa
         QCkGskajGFWkqR+dm6DjXznezVjyos0+pEh1HMsZOXG9WVisVzHsJiOWUgKNgVGpjlrP
         DeX4DeqnN4zHJjwprvafM9YgUlFaKZkCTxu0OwzEoXS6fvxVtSku1s0G1DJDGEFUphyw
         8GNkLBqa9YQuNflW+QBQzjF/ksoKPkhOwnQcbOMeBe0wXKtAxSpYcmDzCnvLVgj5MIvj
         E5/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324128; x=1797928928;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GIJeRMTd0ls3DdqACBpeoBGC/9pBz2RnXR7QXZ5Oa2s=;
        b=Yt+UViXxeUE0UHixvjRGs+aV2c1MC+gUdTY0pqYlcvaQvALz0TASa1MMB8lJ4aebHf
         ga1ss6xU0+VLE2K2itMezGzaYNqCr0YSQkLJ/YZCDionWvpny6y7XTFhYcbiuxrhKy0I
         uV82wJ7hZHSsfkfyhUqioF0a074Vf2o2vGj+X1OdPkf+5+GaQCVDvI7wBnlpvNLk6qVx
         x4p2oKlmW6IZy0qp3vv7+jDYmuxfKnm11325HlKyxPx4Dbw4s1rLn3eHHA8kD6VYH0UD
         g++83X1usUEPVHTm4nabkz1hVw7E2FOCvam3OLJUaoDi0BOjX4e1myygIwFNNeTkZzDM
         8LCA==
X-Gm-Message-State: AB4q+uHPWD2Hrt9JSU74aEa136x9TYAIROJeP409leVNb/qBDyG2b+vQ
	HL5KKYiPxQoXaXAEU50y4cSFfvxSCYAkQlj4NoEbWQ4xyB/IUurGusRkx5yqOg==
X-Gm-Gg: AZFdTZdBpQp/t1llhGLgKgZD6L//vjTzhK0+Z0LwS4pQayw94PLcx/TVnRzWx9wmKBV
	olN1ugsrXZBtn5qZZlAC/BbJZG9g8fusPTVH1XeLDgn6jb+7EjpoQeU8ziKJKDdRQXyyB4KcGLT
	oF15qYgCOY9jnYXVpoUotxsDG/tLsmMFHYcWZ8LrTOVqpap5F75fjsQ5M/1JSPEfQqPJEArvRM4
	CHDBMLrsib8eX2yQdHu9Q8qOQkoav0C9FtzjFmXyNcqZH2qpCV1QiC/YrTIBEUX5965H4tAW5Nv
	DWCLK+5dfwvjgO4ZHO1LVcQEFt9iFx81ZXB3j4Q4l2IxYpqrTDD7DwJeZmMmO3mYDq89cPJg9k1
	ES5Otppc0pfCrXijE3udWa2bmGmg+KPc1HkZLAxD2KQxGxR8cXprp+6RMVglmtaG0IYrW1dP5F1
	+zRLCzagsJu6ahl1JbQ8s84oRKo3L9cPYlaCsUw4N6iBAG8x2ooiFVY/+ed/wy3kpTfPdbdVS2g
	cOFxDzqEoCglHFH48lQPfu1vEPkU3fDKQDve5Pce0/Rg2XEjhXQflGhBOREIg==
X-Received: by 2002:a17:902:cf0d:b0:2f0:22b2:bfec with SMTP id d9443c01a7336-2f4a92cc7fdmr75346925ad.29.1797324127866;
        Tue, 15 Dec 2026 00:42:07 -0800 (PST)
Received: from [172.17.0.2] ([20.120.158.0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm12811875ad.47.2026.12.15.00.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:07 -0800 (PST)
Message-ID: <6b20fd5f.3d9137d5.2a70b6.7fb0@mx.google.com>
Date: Tue, 15 Dec 2026 00:42:07 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7640809631978580546=="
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
Subject: RE: [v20,1/3] Bluetooth: btintel_pcie: Fix recovery from a failed reset
In-Reply-To: <20261214203457.1348942-1-luiz.dentz@gmail.com>
References: <20261214203457.1348942-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7640809631978580546==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243442/

---Test result---

Test Summary:
CheckPatch                    PASS      3.18 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.55 seconds
SubjectPrefix                 PASS      0.15 seconds
BuildKernel                   PASS      24.20 seconds
CheckAllWarning               PASS      27.64 seconds
CheckSparse                   PASS      29.44 seconds
BuildKernel32                 PASS      24.76 seconds
CheckKernelLLVM               PASS      24.79 seconds
TestRunnerSetup               PASS      565.46 seconds
IncrementalBuild              PASS      26.75 seconds



https://github.com/bluez/bluetooth-next/pull/1376

---
Regards,
Linux Bluetooth


--===============7640809631978580546==--
