Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018300;
	b=r/TD9r8iMRiu269qVTbcArM1rwL1hdykUSczxLwMdplOKNovkenRPpaEBTzn6W6S1zUy
	 3Le8pTCKTp2Zpju2JMOl0vHCmICeOj6wCScGohtbm16TvXwIMKB3Daq9Rgd+Aoo6FUmfk
	 RJV1qASnZnD51fDq4TOC9VetubnuFi7G2ezmVza5p5c2grsLRLBLrdz0/FgERm+c+zFBN
	 5g3UVlkgVdiXLRxtVISA/0eN/iBz4VAS/91m8t5SLNZcKtQJlMX7AC5iyWlmVXloNMVxG
	 rELO2VPQZevPiCOCLEmpgITP/NdlQViDvmJPJJjTi/lt/aD+g+BhsVHBWDGZr5O2l6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=YBSO4qOqP5ziEYL89wAwHCmaQd7KZCsPbBlpQu+WV98=;
	b=iJEGPtyjoQv/Z7LWJ7aiVQKt4f1g54eOvmSNN4T9xPsR5xp4woEfa4y5mYN3AOxqALm6
	 4EVa4E16vAwfGtYcpzgaS5cXtGH3QSoMowdW8CmzqsOqVSL6RcCwohCX3I8PPuL1bFmF+
	 hcRY5ehzWSimYA9ApkvEzNWXFkCdlrIwo8AbW2ilABWSDuH1J2i5IA1RdlkvqMHIWt3Xp
	 QMCXbRzMKR5Z32/MBUGVLvXq0zPEcByFtXpyVyD5PKK/5CSnEGWSXj96F2gWvAHKnRunc
	 eIDMul7D3QpGzAzhQ6zC4P0PgcsOtmY60S3c8yJbYn0coKvjz2f9395sD5Lbhhj0vPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLR+jmwM;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2BC606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC2BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLR+jmwM
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso647776eec.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 01:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798018299; x=1798623099; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YBSO4qOqP5ziEYL89wAwHCmaQd7KZCsPbBlpQu+WV98=;
        b=zLR+jmwMrZ0MwIJvzVFnv5v5V3XGll8u+iwZt5xjZDPb1MEXFIpHxFEB5yBEb2CCWN
         6HeIsOQFJEaYkMs0/ihHUvuc9BGVhQVdfDgw94d5PI7k6nHxOB37ID06MemMrtEJRK69
         HMWasy9MGlDE3kHMecHN+KAmM8AKK3UktVk+BzlszdHcMwLI54Rt6vIuLzfaKnzX3NoT
         CXphOg+W3x6wWTO/b6Y2L53SpBc5jLa2s0++OdrVN3J7DyEnHQsXJi8H4sXEjNKimCvW
         frhjjvdkraWiPyoCQcQEmb3Gc0OynMzvBy4LrnwobFBW1UGFjRwjTEjYGK/3YuriTrlq
         RoOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018299; x=1798623099;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YBSO4qOqP5ziEYL89wAwHCmaQd7KZCsPbBlpQu+WV98=;
        b=WdgmO/i4gqIuW8PE2LKzjPXDz0zAGqcMVU+MTRbcp1aZ7Lca/vW5bqo1BKxmUWMqdK
         hQ2wDW99ctx/HZMl5C3XU618fuTd0GWBMGhjYAQWeQmkfYxUEyFveBG5fPrgqjzjPa5x
         8+Vw1n7OLenNivqFUjIIg6Wk+1UF6eFXyczaAGTs8Rgi+y1s60hcHNz+UfWOQ7+6ELNC
         6bkFJTMS6bXKxV3b6GIU2OTnN1lEBFEQOuX47Qwb93uThUUoQPi+kEUXDwmRsosFGe63
         n8DJ4pDcmJPrPmO+4VTnz3xMa8GBjOsAjXY9G9roqrhyXKfD0n9P254v7rN1142UnAVL
         FHEg==
X-Gm-Message-State: AB4q+uFv3+m9qTMQME8S7c/SO1ygycd+3wCTTg1Z//WfrCsDCejtgv+8
	yTI9cvBurFwbeIcVQS2HncolxrZW4VkqwH3gsfXwrpYgneGE6Uy/yOQ/A2ToAg==
X-Gm-Gg: AZFdTZfBPFx2F7nQ5W9ZZuFlQBVOL+E1vKPAEoQGD2tL3Us0iyAlex4NjsWmJt4dyLE
	FeYhUnyhDaz+/VSoZN2ed5ZgARnlsEDScx4D2zZdE3DIpRltuXXc9ikx/gq668mkv/Emrf3+waP
	slftUnqOqI3FH2SXCOGnIsgEDDVJYjM+pqs2dkcnCHlbdNX7CowlJNxkAChpx4rqOoVLPN5U4nr
	sDP8iurAwVXldkTAgrxZDo1DxACMydwCInpSJLXqJ014I7zBncx464gaddWs1eeSM5RP8Yijukd
	5GmuZe/jNPgNkv5nBKcZ9UQvtPkfD9cpG45xk/GTNf7fWrKY+dZi+pGikSkeI7TlxEMeg23zNkx
	oe8+pBodblv6nhf+hlmxyd+HLy7eyyelfDOGr7vAn64KhWKta95z7FFFhHaGLHo4xnnN7styBYd
	t0Qzd6jmVo9U+kqJzPWszn2r7XZu71V7ehQacn0/gVm0v0GF49HR4pjnvOjx374RlA36M8TdBRj
	I2Z8mkBFY0gZRbkR1IfRhpV0K/jV3FcmOjr6ufL5PPFa6PBUfpBsqbQdRM7e/NLmZFxga+Uydlf
	Zob2Zbw=
X-Received: by 2002:a05:7300:5b83:b0:38a:55e5:5aa2 with SMTP id 5a478bee46e88-38b27893c5amr7176561eec.13.1798018298831;
        Wed, 23 Dec 2026 01:31:38 -0800 (PST)
Received: from [172.17.0.2] ([13.83.42.101])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm42442535eec.19.2026.12.23.01.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:31:38 -0800 (PST)
Message-ID: <6b2b94fa.f60b2151.1cd015.94ae@mx.google.com>
Date: Wed, 23 Dec 2026 01:31:38 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5153126700622260379=="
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
To: linux-bluetooth@vger.kernel.org, wei.deng@oss.qualcomm.com
Subject: RE: Bluetooth: qca: Add QCC2072 support over the M.2 auxiliary driver
In-Reply-To: <20261223-b4-qcc2072-aux-v2-1-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-1-477c63dbf9fc@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5153126700622260379==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: drivers/power/sequencing/pwrseq-pcie-m2.c:242
error: drivers/power/sequencing/pwrseq-pcie-m2.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============5153126700622260379==--
