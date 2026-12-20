Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735851;
	b=KmJHwZRn9pzKx9sNXCgJDuoE5ToX1HS5nNztZpd7MgqelBeZ6CCmrVGYMv6/+//3DOGI
	 rKhDljOzoTR/Dw9QdXA9QZFfU64/GhxHFg6MmfavRZiDScPgVdh/QQaZ8dChQPxTVLw2v
	 etuAa882lvoGMBogsMYOfncdjKOMn+UOUIOuPWRx6UfkdDQf4whTJO2wB7Ik8M91hnsPs
	 6GyV+ud1/ln1mz9ZdV4kenDPFwuqwHuWd3MuQnVQmmqpfFz+CDxD+xikrJ7WJAXYv6ETu
	 9iTzjRHe38NKASb9IS0RcAZw/GcbGpSO3vdwtMCRgV+BpNi0rW9AsSCLneNhOCB1ILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ueWrKrbDvZhJgczgMEsS+F6lyJSOlrieuZKZn9JgRmI=;
	b=WKl5To3A204jguROFW5562b+ZZAatzMid7hZNh71hH6k68uIwaDuUUaMJZvUu8dp/h8q
	 6HqhZ9ga6ICFMXNu+imTWHDrcTU97dX6WnfLJ4UOTmPpfSD70qI5YNS2aM6qVBcdvoFFP
	 EH357cMXSH27zjJs1bHS6udFMIMtaT7Sg8b2H/mgYuNiVbVHmeW4ogl9dzx4Jx9DiQV/W
	 M70Rf3yOxCJsyy8DpmJP2PRViCtNJhMyhrBFJg7yNZoxp5EwOAfYUeNCW0VCtvT2cQDqV
	 pgiMK8LkSULfE6d24xOzlGiQQOAEMRqEogUKzxbo73HxeQ4b7+qgNx3HK8utIDExMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XegsPuoi;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39FD606A31A
	for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 03:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XegsPuoi
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5604077255bso38004571cf.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 19:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735850; x=1798340650; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ueWrKrbDvZhJgczgMEsS+F6lyJSOlrieuZKZn9JgRmI=;
        b=XegsPuoiSK4CzjIcH7NJeGU45VOpxGI4d9G0LOPKRGVChD96wAqEmCylahUuSyY5FE
         ihHGMkw4ScOPjyKowp6sDTlSKgWDaZRds8Sy4J7zrn/VJT1O8bm/PhiwoBW6BeSDFzh0
         MBvYFtkMdiELuEZYhOyaTfOJUgHMNhUOlNFphAv94efdc/3Y5iDlc7bN/AxdlqhtXNtm
         hZe1//0CF84vsbB4evmV3r7GiftyhUWBUAbgeB83xuevZ0uqBtrcJyT91wd/0WG+FDvI
         AQSpgtgZLwx9rkxJAAW6kb7tlprxjUIdcqvNh4i+BiYaPzWuXdD4V21vcvyP926h0KSu
         VGIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735850; x=1798340650;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ueWrKrbDvZhJgczgMEsS+F6lyJSOlrieuZKZn9JgRmI=;
        b=UYGvCYj6WD39h/4qvyYsgRLAg5Cdu9FRquFcTlaiui/LcqiEGxk3NFGj553KHcjTxE
         r1TXr2HvNXvDllnDAFiEVEypR3nRr8Oj6vmKhk4jP3+YD3xZtfA6Rt3P0LDfdJt1GAKA
         /eAAG7fe4UD6SSGSWZDNteewWVP2WgheUlmstPf6lnUDWrqS7PfKbzvdu91VsHq7T/nu
         ays0OZTwPOvGqOjbA/2ARdyiLUaiHNqJq3UDvT3mxJIyS1CjulfRBEiN84ppx8uRJwCK
         CACGjLm2ooDMyIRhIt+tjcLl6A5hihEVP6VYyfpI3HPkZ0zdEnROguNu2kQz73xJyGI4
         XfMQ==
X-Gm-Message-State: AB4q+uE+i82WGN7TBrNk3gRNLapOnvO/sTVfVa8THllF2tn0BB8GORUK
	9Asz/VN/5Qny8LIUWQ/bZgLMSjiQAIBV66mgHqb/IxRxUpVghsRBdm821oxz4A==
X-Gm-Gg: AZFdTZe3ho3K2b0RuFWrupu8J04B6hfNmRmITqh3y1XoXOuqYYJ6fYvLJ+Im68R8ZY+
	SVldtNGMi31AGq54kv3qgqJWhWAhA8vFBzqQnQxv6QZrL7LEXhsIIEfjfgyG0S4Nmbegnzu7bvV
	+aDSV2q8lb6Bk4TntN/kjpZq6xS/by46yoMWEsg7C1M8dIiAJpUG66giNoLdvhYKVIdaUGgmpsV
	Xitl7oeb9zdVEMqjXYljrGMd9HfiZs5/r3CJE8dKJggaNBOlHxJt246YYAQqGglj+nnYRqi286J
	29gvtSmPgM4Jdd2DdPvb3qUrsayn4Tu45FhbM/YQ0UJgyRivQVzQE5MNu8q+MOTeCjnWBCFg3Hf
	B6J3a3PVcVkI+jKwFHx4+hEbuW7CLSToAuCM+gfRNp2WFhrE/9oJUPSw2VT6nXn2iKZJEhKPpaW
	qMM7FvFbaEx+DP1l6ikL0Ek/oJJjfwK/8euRdowm8vw0Pm0dm4RH3xjFpWnGKLE4k1CLV9meDD4
	rqqcMjavakjNSNye+cWqK0+LNdPtllw3SbnsuRJEJp0uIWE2ziwpTYo7KElcB4mIXdKu59mNpZb
	maQQ9VOE
X-Received: by 2002:a05:622a:512:b0:535:a5f9:752e with SMTP id d75a77b69052e-5606a743f2cmr52351731cf.77.1797735849929;
        Sat, 19 Dec 2026 19:04:09 -0800 (PST)
Received: from [172.17.0.2] ([9.234.226.225])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm14637511cf.22.2026.12.19.19.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 19:04:09 -0800 (PST)
Message-ID: <6b2745a9.f95de173.193979.3682@mx.google.com>
Date: Sat, 19 Dec 2026 19:04:09 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5393366557536809341=="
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
Subject: RE: [v6] Bluetooth: btusb: support larger LE packets on TP-Link UB500
In-Reply-To: <20261220002447.835582-1-cochcoder@proton.me>
References: <20261220002447.835582-1-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5393366557536809341==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1249138/

---Test result---

Test Summary:
CheckPatch                    PASS      7.33 seconds
VerifyFixes                   PASS      4.64 seconds
VerifySignedoff               PASS      3.16 seconds
GitLint                       PASS      6.75 seconds
SubjectPrefix                 PASS      5.69 seconds
BuildKernel                   PASS      28.82 seconds
CheckAllWarning               PASS      33.97 seconds
CheckSparse                   PASS      38.16 seconds
BuildKernel32                 PASS      28.52 seconds
CheckKernelLLVM               PASS      30.46 seconds
TestRunnerSetup               PASS      671.17 seconds
IncrementalBuild              PASS      27.59 seconds



https://github.com/bluez/bluetooth-next/pull/1423

---
Regards,
Linux Bluetooth


--===============5393366557536809341==--
