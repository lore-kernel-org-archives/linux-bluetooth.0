Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685803;
	b=retbf+ltGlPXGu1P3Bxn5TXZJeMSZa4TrWkChv4RkxF/GPswqcbn/0GN5n1ZtW2aunPb
	 6fYiMT6rrAPdAxueg+Yxu/CGxm8840L9b9zp3pMMuQVAAl2CF+4kGWIjztvV/JRwsX//a
	 +aQSr4KsLU3t/Ul2nE2Nt8qeCmk2mV13tI3AYN5Wubeo2j9mE6YikLaz9QWHWExIYkK33
	 GQS8h8v6lFgstwDbcneBksoDrIwQo4xhCYv2/qhNxIHIanwkw8nEiTsFWh163NGVXTXyE
	 UXws9uellJbXhVsp0yi264ScEDEactjeqDo8jM7WsDTjL7ePZw72mHV3UIQwXKt++VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=6I7BYDOKwTpZ608J1A/NLTqXQp9zc5bQsX7OGfxpnGM=;
	b=i1BeHiytSQb7RB7hHCYTERd75sHnUhnVjRk6gfIqkmUMNHzLT4IbuR6IfuI+EiWS/N3m
	 PdpSykCXnPQ2MrxOfvq2fj1MlNs7jQxERAUP8LEuT6GAFPxUVgMFxBgPPzgO41z7mILld
	 rHmj3kSkIK+kDXTNcF8iAxd6xu2oCRHP65nIslo4x1Ik+HfjHP4wi3N6YaI+yuK3QvLlZ
	 E26Fcxe1OdXYo7i0PalGpha2oFFGMRDuUGx2Spnr2OeBwQ00frNpdtUFG391+v118Yc9i
	 RYaYEwah0t+wqtiwWtM6rRDNtMfKOdiif1zflDp1fGcopRMoYAf3C11uxG2DVNhP2Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bnxkl3jS;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1D3606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 23:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E1D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bnxkl3jS
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949680e6d83so346997385a.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 15:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685802; x=1797290602; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6I7BYDOKwTpZ608J1A/NLTqXQp9zc5bQsX7OGfxpnGM=;
        b=Bnxkl3jSiPE5D0+J30x1SU/jlwQV2cgcZ8Zj/+oEWcSq1rEHlcRUMI+j8dG/NYr5LO
         Ag25efTqaPsyWC9dcC0TVFGmlTUY973s0gY+sbLY4HTeTYsZ3ci2XuuLMEbwULVC9H3b
         ZBD6QcYqdBTpq2TjNQC8brUo5sdLcXZO8jDE+5l9/+dX00aKP5jwQul3lapMXizuyVpk
         SN7hP2NMbRBJDBOWFbjjn+fF+ISaUDzvjqZeiBeAbv74oApiSMgGgfnSGZ+Wo/n15v1W
         9F82ialDRggbNCQv3ekw01g7F2MFgW7D7D5PkCb3CJlxMPeKUL5MdDOcYsmf0+3dbBjQ
         uRoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685802; x=1797290602;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6I7BYDOKwTpZ608J1A/NLTqXQp9zc5bQsX7OGfxpnGM=;
        b=bpPyWJf1cZ0wtmyKuuBvptSC/K68FSsfhR24XT6FOgPmKpEXLK4X2R2NoUZso1gg+G
         +veaCes5AlpfSWwVQ9TYP3sZNcX63fLIwXvHTZvAe2GCq0XGWqEBvTPctVRY8hl0xbDU
         5ovCsqpgCgXAsMTxNv+EOsKg+dfY9CyjhGcJH3GoIG+qutrXj9IkJ7hN/O/AzZZZKGZP
         kHkqAUgVliJ5IprmiyXQdkCKxQfUnC2psdLFHMVKbzjDhh7gVl7qjhTEmhY3q4pYo68I
         x9TtT3BcJZHhHAYt6bRWxGBZCuJAJsq1Ur+V/QLPF7b6cjyzYP0SzkANHrRM1jigAekX
         kAbw==
X-Gm-Message-State: APuU4Z+0Rdp7X1DIm+in+wNhjWC8O9c4a70xEfa4bncl0slGiwOK/5Zf
	WYT1ARobhSOhwu3JbTwr+6EHujo9hLKiYCFWQYGR4SI9al6cLMn1hawVJkWEXc7B
X-Gm-Gg: AZFdTZei8AT1sNvCyUOUfhBqFumUeDJUTDwFMcwLjBXNfm138/15pqzVfnZBztz1bwa
	6L/WJpZc9582eGkGgJKY+JYYIJvsB00Zn3efgNt+6sppIZU2gMmR+qUsIfsLigANVAGxw17TkVw
	9oeepk358ubl6erL3dmazF7uz2008dzfI9DZUHqpjNjhmMaB5qNVmjfDkZY3BiMLhadiwQnC7Vl
	q3TqCZtDxKy2Pc4LBhX3HizlRpKtHLoSKMQ4R8aXdZEsbyFDbCpmFVst6DbThAGFH66yw4v/znQ
	pDW6rGDax8j/L+xMZzy37c9n3IhAvzny4wYGnmrWA+mt84JLmTShI0oNlnd8WCtehk7JzVveFlE
	CKOKZN6Bho5IImpD4eanu6ZwdEWRIYVvJ4lQjwfKWWrAJCkrlh7IKPDjX39gjb437MywOHLFhA/
	YZlEkIqLRfM30hVFs6eCEg817DjhSMu9fXqev2at0ojZQMYqZc51whS9QY/Ynb116Gyx29JeRH6
	M4rhjQhEgHIwBR/tETDrCIGEB4Ew/7Dis+XtUr5aXGUGtFq8AhBDCm1hW8I
X-Received: by 2002:a05:620a:1707:b0:947:b201:faba with SMTP id af79cd13be357-94a82e1b9c7mr1738178985a.66.1796685801925;
        Mon, 07 Dec 2026 15:23:21 -0800 (PST)
Received: from [172.17.0.2] ([20.96.175.0])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f52638csm1044689485a.43.2026.12.07.15.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:23:21 -0800 (PST)
Message-ID: <6b173fe9.18a6c529.39ee8a.74a9@mx.google.com>
Date: Mon, 07 Dec 2026 15:23:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5681471452912575246=="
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
Subject: RE: [BlueZ,v1,1/5] doc/ci.config: Enable CONFIG_BT_INTEL_PCIE
In-Reply-To: <20261207195417.2245741-1-luiz.dentz@gmail.com>
References: <20261207195417.2245741-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5681471452912575246==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: doc/ci.config:114
error: doc/ci.config: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============5681471452912575246==--
