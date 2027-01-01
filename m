Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818657;
	b=1rl88qqgsNbih+f0wSZlrJwIirUBHphmfiBz/8vBevBoc/vjf56szhBxjok9T1MZUxNT
	 s5af4MvZ/lp4CYWJYMt+wwZjHcRdF/5AMJWzaxmB3GyTJ27jKNubfUaelsluEQx/XBuQj
	 3drEt2tFy6nL4d7ylN7TZ+i8EsKootN7TwUXmgeC8Cm2dRXxS+uuEzkNoVzxvoAWi5TSa
	 00F8c02g/PgSmtbUPt59MnmQAtVrGiD4FQC/ZWdW3DnCpZbTotCX+IXVa3UavfJTh7Ih2
	 v0liWIkeofStvGL5wZhhTakhqzxFHXIN2grSRD9JEUAVqHavUzgh63EIIAhjOgHgYmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=475CikhmgwGNSMDJxassPhDH4pbVgZ9sTly6iEYzR4A=;
	b=LVjVahL0hLN3ikhPMp7HmKMaZvBOuGjHFluOLUNcLPFab7ZnDwHvdLWCAeu/TZ4nElnH
	 rXi7XgBLOdkCgCdXK5IIMbJ4dIkweLVlLE/697HithFaX5gpKrQDx6gzZ0E/KpG22uL1K
	 4bhH/uaBmkM4zAtj2zZG5imwF3g4QoFu/1ELOEs+0toczgNc63mOyVLQYj3Zh8a0q0esw
	 Z3gNu0eRN2+5hsg28UF2j6JhWVFktBbgyW6G/iqXVYjuiL+7HhXK5jTXhDVzZ9MSjim//
	 EpN/aRlO4eIlquRJPtENDHPKA5WDspiEyClYtAp0N1CSq53HQd7lcwrL3L3B3KBaZeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfACf0xF;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CA8606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 15:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfACf0xF
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso5413016b3a.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 01 Jan 2027 07:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798818656; x=1799423456; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=475CikhmgwGNSMDJxassPhDH4pbVgZ9sTly6iEYzR4A=;
        b=NfACf0xFeLTZtYib+8LgehZ3WYB+9v085ohWwp2quBckwPSKdqGlsDVBcBZ69FueTu
         /QLKhrJfjPzJvcXuBMA52G4NcGr+d2YOZ20992ESYebD0JLayqxhhEfqahiQp5LmQoUE
         IRqwHaxPnb97RisDc0V7EW/MIDvrcFka/wJQTeKbc+eV/30WqezVqjW00yowVTN8RoSd
         ppjNHU1Ix/T0P1ZwiakT/fSXhLYYTH0r2xlLnZ8XDNYsNx+9I34wfUis+wOx9aPg7U/c
         8TFCcL4NEMlrYs7fecpgYw+zi/CT17+AcWjU/5/cKSDtd4yGpplraZpcrhuZVtdt03Lv
         1vrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818656; x=1799423456;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=475CikhmgwGNSMDJxassPhDH4pbVgZ9sTly6iEYzR4A=;
        b=B6/PK+NuZLDGBDPjE4TaoFQZZut2L5RqmmDSx6i+6yFl7Klz0LuKqIOQ7a7r3RTn4j
         M8NHiqe2UP8Dx06iF88QH3xF90Jf0kxHItdhMYCISqXYBbqZwpINHwIGFUXWQDaYklDa
         0YmRNrZrb/MoDdIbMCJIjfIGphDHs8SNZo41gxkiWZB55o9Uf+byq2k9GWg//5W7fOKU
         nFBd3axyl2QQJtbH6ZpidoWv5WvKvhlCAgzvIzflMv75dChU3XPeOX3ux+hMG6J1cW1W
         UjXMXdN81oMiq70mIO8n25wRfTKQy1S5D6NkfXuK6YY7/fRl11CCNwzGgSKesDPjtSab
         w16g==
X-Gm-Message-State: AB4q+uHyPMZtzvjhZfKSNRGT8p3wOI7q8HcZay6Nk0PYo1ah0YewmU+e
	DMJCX9KAoO5YLAyck+hfIf/jSoKNAQ334oscQt1At5x6lbIz7AlzZ/tnXeJvPA==
X-Gm-Gg: AZFdTZeLVG8q7UHOvehB879gGHjc0uwja0kolALSzOIV8vxCcQTmj/VdTEY2p87KS9D
	glOjALigzq4eNZrBpyE7FQBOYYVOHPSt+OvuZHJn4cAR6TBnINmyI2BLGMAv/HJGc8MTX3oxfzk
	26akeIhV7M6aOJo3SO1f1P5vdQKMWy7p4WA4VMphTZR1UM14Cl7WpVm3ROBFfRUobGwvKq/Cbtd
	g2fQOqrdwet7bPBDWWLmvvWSyCc0hzc4pNju92WUqm00n/mP+vvsmAXNd4MlUJ4lRV0pdDqtrgU
	o/suvUgFF74FyPtMLXXCsHcwN3ArdJFqJIR+j0B8ZabJ9oN/L+DDntl1KUYZwj4MfS8uiLiJM0o
	I16hCTEJkq/P+wSPIIfa/n/fGTomKwTTLpUBcpSdm7bVxTkg5k1izAoApTDhBhLPgpWrajtnHu9
	Hjagrp2aOIMiLRbQU215LZBkT6UkKZEOks6ThG7JIGxCGahMkvytAmsNRrhbQqiGvWIyRwgHXWU
	K/oWes7cndvOf3A6Be9Ds6dC2d37KKj+Myw5ZwpYSqPjkLmqH+FEckkC/diZPxuiG25Vgj20SCF
	btcizlw=
X-Received: by 2002:a05:6a00:a21d:b0:8b7:a925:6f with SMTP id d2e1a72fcca58-8f26fc026dbmr18200420b3a.15.1798818655992;
        Fri, 01 Jan 2027 07:50:55 -0800 (PST)
Received: from [172.17.0.2] ([4.154.246.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm29457050b3a.37.2027.01.01.07.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:50:55 -0800 (PST)
Message-ID: <6b37cb5f.a48eb337.15597f.23d1@mx.google.com>
Date: Fri, 01 Jan 2027 07:50:55 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5902042803762496739=="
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
To: linux-bluetooth@vger.kernel.org, arsenova@a7snv.com
Subject: RE: Bluetooth: hci_serdev: fix hang when unbinding during setup
In-Reply-To: <20270101122000.3353833-2-arsenova@a7snv.com>
References: <20270101122000.3353833-2-arsenova@a7snv.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5902042803762496739==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: drivers/bluetooth/hci_qca.c:2156
error: drivers/bluetooth/hci_qca.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============5902042803762496739==--
