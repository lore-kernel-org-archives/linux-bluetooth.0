Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462813;
	b=WZyoT49RRKv/wwi2TFrnAIoZb2C0NNHbSaeFfzZn9Er9sxqpkKZYI8io/0hO8Ld6lx+b
	 RE+5nr7e56cIsWNTJ0a17pWQeR2aNoTy3KVaTqXGvxJusFwqOdOucMQyUg1xtxlU0/bVr
	 xYnV6qlmrfz7uEnJWzRPnsSoeYMF6zYIm92fUDC3vYiZFIHrBL2MyDMkMyRbvZJn9Qrl7
	 KYNK7qM9sAJnf4wsiyWQrP2WLrCpWi6cebzO7spM09WdvlsKtIXRvLlNJ6ikJtoOcKt9l
	 yEhWVnCF28ypwSfaJc5zCk23ze8HtndZhXK3yGsXfSSMPoqO6oRDi9SivY+T5COO+AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=1CkJozn+BBo5QGFkUWgpy+j8Gj+vUCzKYxA1UEFiUAE=;
	b=wYpuo5kzpNkfYlBkwoTeqM2VU4cI8zcIOc2qxQwHSw5FFJVxQdK6/ipFzCFb8AtOKmlt
	 S7j733uxmdOh1bFm6P5MPDE4P2vN/GFhlnS447pLhawA/aPSXFoXwyAGbOsXU0zR1c1IM
	 0eIXjciUXsIFkGh/oZZlTOY74ZxLh0icYWF5KwMwVLtDvnUoune/cyg4v+exmLhpJm5kb
	 zDysY6/FZgD7bsWiG5YbtNgUtP3VRhDy5GNM59vw6CzNL7OtCrg+yefy9WKZiK3YrOOR4
	 vGGuWYU0gvnmKFVQNPAkE5UpLG6uoZsuuMdXFxyz1fuc03v3FsWBqe4/7CbUVpsf2+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAzuxDR+;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE29606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 23:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAzuxDR+
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94960131b30so19515785a.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797462812; x=1798067612; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1CkJozn+BBo5QGFkUWgpy+j8Gj+vUCzKYxA1UEFiUAE=;
        b=IAzuxDR+YfQHKpA8jszemPpY1HpEkX66rpwwhtVlTjMtV8Mftx+Z2+D1RqobTTph2c
         8b1Js9DMyFH6S171XMEkbGPfK7dKrYkp/mTvd9DI3u2yTuQDZ8jNICdPtrSB805h2adg
         FMbPbFN6TNKccS6Y2fs8gu+ahCAxP84n1rG/LMvQFk8KJWz+/D22ix1dSRVslWXkJpyF
         D5CCQOwvK972odYFbdIBUlLWiBMIFPl0lBy8onBh3jHQBuWvSKn7O55Li96ViqgQKEvz
         XALXMYOTdUT5P6cGYT5lnY1ZJQWh2djlWp4jVPix8m5Y3j1QTtysDnbo2IvdouyQLZ0C
         KNpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462812; x=1798067612;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1CkJozn+BBo5QGFkUWgpy+j8Gj+vUCzKYxA1UEFiUAE=;
        b=K8kvZS1eYHG4+WeDVBo2SuqNxtVZDHi8eCzx0F2fBkCfjtpXL5IHOf2FaURxTcv9Jq
         EXiR1EEIFmFyauPgRWtpRvS22htkz73eYnzK5WqmwVG61vGaborKZ7oY7qS+kZhJhreV
         dhVGcI5/z++JPkNoDETNBzF3JrFM0A/3P1lZKrwO3jSOv92OxAjy1vI3ohaIyZU9R2yo
         ACHcqzo/kWuYy0Gta9fvuWoWuCdXiOTWI4QVVUENnioewDJzD0A/noqGuyg1QaRr7fF6
         C5QKnOJwb/r8bHr6P1TQXvkFdBNyAMG8mYY6s002RebMLeveLo7Q2EsM5uRlNmDGrnnZ
         +hGA==
X-Gm-Message-State: AB4q+uEYFgilcAvNfbRGkEzhXVqc/gnWQ2zAEqJ4P71wvGgrp34CJXD+
	BPxAciEmO7qJ1ETBZH0BPzkkIZCqOQN8cv3sUxRcjA+jMuTBIaFkPAN/fHvGOg==
X-Gm-Gg: AZFdTZdNoPMHUscYVcfcNaH06uTeP20hwoBTyDIgEx1unuuBPDyDNxIeO69X9YRs3Sh
	/HD2D9UOPqtioEnMmasZIccH0fELTYOqTcrZzfpzmSwWfvFitT57NsVOuLAyhLQVeH0NMwxc6T0
	b4jLdwicBjj8nhS/8g/1gFTgpGmDwtJMstnmoLa1c2SYeucDzMxAKSJmGAKt5i30Cjv0WbE9Arh
	0Fxve0E65iYuqvBKU51k2uCROV0+dcubMGh5L47EsGSLoGPG3NjXXaTdEuIcG4vlfDvX/slWR4Q
	EPPhXiRAo7LjTv1PeFDXF9QzRntbaJUAvdV84qRYLCTyyPxuOERiIUsvuvnDoPrTfnFQds3VQO/
	c8Z/qAQoGJev1yR2nBlABeuPVV/A45GFTsNh0Da7A2aQ8FkfpkJO8T/KeDoQ/4ImvLvWpJriQFP
	+ylCnd0D8k9863d8WV96I7uIj8glNQqii5cKa5LJTu8AOncEo00LMdhZyvVU0koTblOHZAcWl40
	q5Yk/iwDoFeEKkyhNiSxNfXJoLvzatIJifDN4XoFDvLwGbZF7xyfcwdlS5z7udY2M0m0yRntRTy
	YEK1f5QX+pwSRX0IvJgt9IvtmFTR
X-Received: by 2002:a05:620a:1788:b0:94c:b8c1:e320 with SMTP id af79cd13be357-94d7fe4f1d5mr713134885a.29.1797462811637;
        Wed, 16 Dec 2026 15:13:31 -0800 (PST)
Received: from [172.17.0.2] ([40.79.245.51])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63bbasm291689985a.14.2026.12.16.15.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:13:31 -0800 (PST)
Message-ID: <6b231b1b.58979103.226a64.6a58@mx.google.com>
Date: Wed, 16 Dec 2026 15:13:31 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4124147691332005186=="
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
Subject: RE: [v27,1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
In-Reply-To: <20261216155858.102529-1-luiz.dentz@gmail.com>
References: <20261216155858.102529-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4124147691332005186==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245686/

---Test result---

Test Summary:
CheckPatch                    PASS      5.06 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      1.25 seconds
SubjectPrefix                 PASS      0.46 seconds
BuildKernel                   PASS      24.36 seconds
CheckAllWarning               PASS      29.14 seconds
CheckSparse                   PASS      30.75 seconds
BuildKernel32                 PASS      25.07 seconds
CheckKernelLLVM               PASS      25.25 seconds
TestRunnerSetup               PASS      568.78 seconds
TestRunner_l2cap-tester       PASS      16.19 seconds
TestRunner_iso-tester         PASS      11.78 seconds
TestRunner_bnep-tester        PASS      2.94 seconds
TestRunner_mgmt-tester        PASS      85.40 seconds
TestRunner_rfcomm-tester      PASS      4.22 seconds
TestRunner_sco-tester         PASS      5.21 seconds
TestRunner_ioctl-tester       PASS      4.33 seconds
TestRunner_mesh-tester        PASS      4.18 seconds
TestRunner_smp-tester         PASS      4.06 seconds
TestRunner_userchan-tester    PASS      2.97 seconds
TestRunner_6lowpan-tester     PASS      4.16 seconds
IncrementalBuild              PASS      28.68 seconds



https://github.com/bluez/bluetooth-next/pull/1392

---
Regards,
Linux Bluetooth


--===============4124147691332005186==--
