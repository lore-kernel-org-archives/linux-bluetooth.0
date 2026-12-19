Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662157;
	b=cnmtX0iFKaVPx7q6uLU+xruovmlNS3Jn2lIUsQ2ZdAdEYhegp09WhncaCoJUHT5pMKF/
	 2fFEG0bmXEOdVmaHKzsUOJhmy9xnP7eYUMJvu+vGUNP5qA76gecpbV3+aI7FAXH2owgrm
	 w9NXXYfAvNVBX19ENyd7TrcECvJH/XI/CKv9wQ5uPhrYDyGVhcwQVo4yGZtef+pHkxzSv
	 Zzu/ry4m6jDqmoNHRZ//cuG8C+0EPtP9sqQTGRKA1FIcL3njS1r8m8egPgUwIyE7yUKr9
	 vn1Pyw7YRyLTpMIEze5oNa6LjsJt/rKGmhrcYT+C0yXToYuw6FIAwScCSRJkCp65+Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=aHxb2zxZj043sUlpnjEbrwKFfhcRcOjIcI7CIUfz8gQ=;
	b=LZ61goV0tp1UmCS1X7cL+yFMSnto0hajc201/+uTVtNcJbvVjzsdnQ0gfdJRbwhX8Sif
	 Nj1/frwUikUuUahZYG/gjtxhidwiO5Hpy0R2Dni0bxQe+HcHzZm7e6xk9cH93eRooN7xK
	 vtjLHH4yMFCTNX1oiKW//umWWIpt3n9jqvFHZhJ4zXiqrsc3AaB8phibvlfNadmo6VhRy
	 POoBPZrXYrH5IgEa52WwIfp4S5IBT7ANAt61N51TEKhP106LN62hbenwIUWz17a+rPHxE
	 cdnQ0bwDYW7hveYuXTxmD/yIRvhmjoJXOdTlwHS3kmDfqNnAp79Hu01NJxGq42IU0cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBtXEk20;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9AD606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 06:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBtXEk20
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-57148b8ec14so1035153b6e.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 22:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797662156; x=1798266956; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aHxb2zxZj043sUlpnjEbrwKFfhcRcOjIcI7CIUfz8gQ=;
        b=MBtXEk20AQNaN/oOO51NDLiKcqVTp2phm4UUeKu55+mwFGZjpT1+sOXTeqmcsQM1SR
         93rddXy5MQquCV9k3N5WHGaGYasrLGqzZt8RDQ8BPIqEt94uyTG/ANUWAlnI08xlRfu9
         J3IAySDIZctsNWbdY7eCAO1hDOnwEl2FyS5gWjswueQ9/A/Dwj3neas+lHazhaXC8vDb
         rj25bRW1jjW9T1XJzHqViiwFVMrr6iaO4NFfoBd5JZV5zX63BsZSbjQ5+8S4DvQoyHJy
         3eZFFPPp/g0qD9HQOI362XUlyNlM0VQozF30jH6zIdhdZe2vpm9oKGwXzYQc95Ojb+oE
         4gIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662156; x=1798266956;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aHxb2zxZj043sUlpnjEbrwKFfhcRcOjIcI7CIUfz8gQ=;
        b=0guCQ+r3btT/19bV4axQsJLpazo4vq8T+Xc3B7U0BqCR/uSMMVKqKlXbtesHuqVtlQ
         0FCR8uaem8ZroSSfeTnLVSs0HYVIplwpCnyRVs1AD/J2JoJ50ZapzkEFpkcIrPasTgA2
         dbfd1ySlmD/4cJ0r/bO20ciRHssMhEDw3WwOvQ9n8lxjOUepFuHpzLbuFzNKL4bUPppL
         6U3qIFL2SW9i9MqQCgWjjFr2RgxK7V23dpxr7kKxXBWS+cLiRPf0YxtIeBSMJUFX91zy
         pME/wrnwTfsvKZLTjCXxIBsRkFPFL4SJENii6C3O/Y5LMyuhfu4e2BBDlBbFqkreKYDe
         /GEg==
X-Gm-Message-State: AB4q+uE2aNvyxDLsrT2kS6JsQLrX+ox0FCbAUdEgwZ3C7Ub+MQvLlBk9
	G/YaREeFtNkgntXx/0sZWSvtjqlJx4QMsWdMjYG2AWu7MA2pnj4pbIEe/vbD3Xkw
X-Gm-Gg: AZFdTZfCAoZ1CiuK8rC15sPs9/JUN1W1cWfCXrXhhvI2p2LwckB47EGGWfQGKaZQEsl
	TlTcOV6FwzQSS1ZM0OiLEQiHsGid4An/cTo+NM2vojm02nSRVZctv7yCtxDDKuog2ZWBs+9RsXP
	xa1KOukilVoac/D2H1QtnQJY8747rNU0+eya9A9ktMStjoshJrGGRfS5PJtyKG/PbqNOb6J1Y7/
	ed8tsl11dQt9eGPPeUG+d4Qy++6LVcf6vteP6VycIskUFzK1wfoTLTAm0nWpwA0KYRuKeaZdoGX
	KTG7k1/H47ogqfEzWeWoHPEwL2OlI6fwak2SITBqO+t/qRib/5/oNgQou+EbZGcjhr8+cRjP7Y8
	6bWLUvpNvU0Mg/qUN1kzuO8mAB2+mr+sBL+cPaRvNj78o0UNu8Vhi4WW3MGg2Bv1gwUIH+0O+Aa
	+LLT3X+iQQ53xcaxz5tRPabYN0n16Uz+fdB29CYekeEKWhM4qTDo/d27/gNscqUxFD2cfv/KsUz
	72/vr2i8dh97AQR3JRjKmn0hwV2ZBsaTg4jTPCT5/DwnI4dALAFKdm2cOQQT1II+YSKv3LdKSIA
	dYXCTLeUNQ8=
X-Received: by 2002:a05:6808:2e4f:b0:571:c073:74a1 with SMTP id 5614622812f47-5853e66ca0emr852249b6e.6.1797662155677;
        Fri, 18 Dec 2026 22:35:55 -0800 (PST)
Received: from [172.17.0.2] ([172.134.219.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58562d40a25sm598904b6e.1.2026.12.18.22.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:35:55 -0800 (PST)
Message-ID: <6b2625cb.980abe56.125591.8d38@mx.google.com>
Date: Fri, 18 Dec 2026 22:35:55 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2918563855406614618=="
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
Subject: RE: Request live LE intervals and leave PHY selection to the ACL
In-Reply-To: <20261219060757.157042-2-cochcoder@proton.me>
References: <20261219060757.157042-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2918563855406614618==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: profiles/audio/asha.c:403
error: profiles/audio/asha.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============2918563855406614618==--
