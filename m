Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660756;
	b=CPAa955ybOCoznR9O9nquRwdE3s+HZIoj3vucGl6t8UNEVCcqG6nb1hgu6p8fPKLCju7
	 r/2bSZH41QQyujc6DasiBFOZ2ZhmQKOl503mCX1NBUvX3wHdNmQWubLwrxDGvGBlbIrZz
	 gL/Lz//CmYL4Y3BiZV+pWyAM+ORNccdflu/OyqU0/52SdYw97yod2Gx+oz8MIqxhJU8+D
	 1FEfatGDEssuasaraGbnYXxQ5r1SwCGNOxYM8lqHq1ldrRnI94IuXbyR98QXJLDAE92wG
	 +o4mHKrrJ+C60P3Eo8VSb3VIF87FiHyJlhR/STKPhvOjINFRvwPGv0Ta+7vAMoZbvtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=/9z9dezb1By2R6FALs84j9Jy3kg1wAyi1bLnB5D1A6I=;
	b=5DvvXsxzEgFQOozHcEMbgP7KSvaOuloUGJBBfzH3aElSGW4doq82z/OxwtGvC1ud1Vqy
	 8uLVa5sHx87vZinT8u/ezNnoPVqM4DhvqAVZB2DylPpx8f5Z6lLC9NHsOrEzrKvj07pPk
	 YgakPvd0/5mIQOSih0djGZ6Y53XOf2Sb1wd+WCNxsDt/ZEsp4cNjl5q6bXOzvDzsk8Peh
	 pBtn0rEnSaMee3KSx7A8ioJgXAbnHsI0lUpKyhQu9z8C+3JeEt6E2N/DhQNlzgQGDR2Hz
	 Kd5cDTChs6NuBM+eatVRy+UO5ZVmyInuQZwlatOlD6LQgn/F3VjunvCXVGma/j9iYKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOg36THc;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AB6606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 16:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0AB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOg36THc
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57309bd40b1so1553259b6e.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 08:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660755; x=1797265555; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/9z9dezb1By2R6FALs84j9Jy3kg1wAyi1bLnB5D1A6I=;
        b=IOg36THcPEUAsqEK9V8hoM4VwkKFo7ZbC3WKInzYu1eFIgIqIBhVn9wb0siNmxu+65
         fijjLs54Iw4U+SzwzoWxe5WDU8Chjc+LtBZrTdofqG7RQuVOjR5JtbvJNe/F77bTLPl5
         MpAiM3ijh5D0aQdi+mpGuKacWuNNgxj2s3aH9rcqNqpN6DA8MOTpzKpOxCZBAbJv/L9Z
         h/AsqRZ/bSB3he0K4IQpHQ/1WLrtQskI14AStBOIkAEo1J7WBjV0N0vt8Zy6kZ4hYn7r
         zrNofTRD/ceUX8mECnX+ec6qpUmX5WnTrviQvLTOtB/AfKc/zLCFQ3ck87I0GNncF7C8
         yJuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660755; x=1797265555;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/9z9dezb1By2R6FALs84j9Jy3kg1wAyi1bLnB5D1A6I=;
        b=G08Sri4XwlP5YdWHtMsvEIUiMNPgUPRsQc1KQYUAEvHN7tV8HfQ8m81wJGw7nuSoKG
         D1T/r7JExdtWoQiZU+har8Pxopoy3XRa6T97E4XsgqxZ3/bn0jE1gvgB3qRTDK+VBjVi
         PUBR2KRKAZmS4/XLI8x4xyd8uDOjO4hXalUBe3VXwbmf6qGj1ymZoc26vxpE+1/+v0cM
         L/9q9P4f/HkeLbW3trb4Cd3aU/Oxn9WRXOuHfE1yFBCfbJ1fvXuQySrKu/wedBEG/sGh
         QYQCGyC3I9tjkCu1KZSgh/Dl+neeOQFQ1Wu0lekr9/iUWSOFr7FCNRbPMYOXO3uD6d4Z
         MaGg==
X-Gm-Message-State: APuU4Z+Eq7BpuaWfx9iUIAqvdcoYZBO159p/FYdJZjPdG55UTB0Snbkm
	qj7yEV8x89yRa9R7UZWPGBOYvlGK5embrazy8VDWJnmj8DTPFxgBgQwfTlKU1g==
X-Gm-Gg: AZFdTZfUhO5wRMwj3wSKOXtc9pChOVX2+p1PWzd4a1JoAprTHzuxbXmKqzzLXkCaofU
	4u+W5B0AHgrkqKYfpbFCbLcAEDsYSTxf57SMMolrOv0xYEqQ7+QyJBzTPGx9Vvidwt9R7WCQ4ss
	EXsR+4jtP/ua75HyYGAPE76VHAE0Zuy7os6Se4r9lCUNxWjfgtUlNsgsBAkTmuJDVf0Ri3BHOjk
	2iqPibFeBrXIxtm1eL51UIz2aCy07haNlhesiQQ7NgNeJXwnRtaCZOwNLHSLptZu5ckimwVRD/0
	vL+D4ifN/MjnetKJOD9mnOqmhONa5gSe4C1oa9PHtQMajexswYcf2fbn3oAPGxiZ5DjZRWXWcby
	MJSxxr6m12ZWLi68PO1mk1C0fi29osA1oCx91S5VssyZZDvZK8zo9O4tR7bMkFV+q4JmEsSFVY+
	uCcxu30R+30qasrrBA+xfS3bK/OCGHJ0G8iZZucIsnGV0QQKM4eCKUzBb8MJoV5PmIgC+wp7yfJ
	cr4Ymq/sQwigvj+WaaGeroZI9NzAJfcMny3v3vSm5ZVbiEIazNu5Y90IOSmfVJZ
X-Received: by 2002:a05:6808:c292:b0:576:b73b:f26a with SMTP id 5614622812f47-57f205c49f1mr9869860b6e.17.1796660754861;
        Mon, 07 Dec 2026 08:25:54 -0800 (PST)
Received: from [172.17.0.2] ([52.176.141.84])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f4316d6sm8143545b6e.2.2026.12.07.08.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:25:54 -0800 (PST)
Message-ID: <6b16de12.e40e7ce8.2298f9.dfc9@mx.google.com>
Date: Mon, 07 Dec 2026 08:25:54 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5334109774357782534=="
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
To: linux-bluetooth@vger.kernel.org, lee@kernel.org
Subject: RE: Bluetooth: Fix 10 critical and high bugs across 6lowpan and HCI drivers
In-Reply-To: <20261207154915.2417-2-lee@kernel.org>
References: <20261207154915.2417-2-lee@kernel.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5334109774357782534==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: net/bluetooth/6lowpan.c:742
error: net/bluetooth/6lowpan.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============5334109774357782534==--
