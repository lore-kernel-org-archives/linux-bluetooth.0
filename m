Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146226;
	b=KD6pVpK9VGInx4X3a5EkVOAVFWztjYbeKfhUz9+Zb1mk5nkMuOi/0kfinabP16H5qGig
	 2aJGSCE1x/s5klvsXYPkG0I8puy1t/Pg/oZNMJ5mcTqPDsOC+yeVVlPce30n+QrLXTFyn
	 Gb1KIQAheKsz4JM+WrILSPrcfnzga56o0NWm89mSk8z1tGEC9eLYOKk6bCE/z2mGHH2QX
	 t2v4J9Y6NwzRAT/oJxDxTCWmJWj6xp6ghwZtNTKT+Wi+eBe2J27kzD09/tUQSauSdk/pV
	 9c5xGCVuJRx9pnLEmrpkdsI76hB6zFRPYTJ0FNGpxfLVXRzdOwy3jlsCePNglTTzRNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=X7u2zBGB+ksicPRvYP+gkKy2IkEyCcZnVgWDowFDBHo=;
	b=EkuPRnotCOvJJAO0+XGxZpNyVGXt4sFSOleotfJizzqCEAGElvfhiBouZv0w/n+aa0yF
	 ULKDcV8owIcH2fMDR3kKUIaznKMvEdbjrMgIeIlhkyQ74fSRQkEocgwuuC8qpOmUMXbzu
	 zhf2yC1k5Rb1YSPf7xybKyLeB/6ftI/D35PEEcbOZTR471a2SMyrQ462Q8vyEBkQGqrch
	 5HuS8YgwqDwgZEbz2V16UkW4RxDQw/Wo15SnVh+5FTo7Y/1JbvJpX01UIbRAIGVq/VX2e
	 gIxHLNo0rxz5k+r8toB6xNYikepL5VRSyrRrMsShe153tIsvhGn3YQfzyO6/nyCj7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KACAlYQJ;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7730C606A33F
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 21:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7730C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KACAlYQJ
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56036ab118dso38600941cf.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 13:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798146225; x=1798751025; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X7u2zBGB+ksicPRvYP+gkKy2IkEyCcZnVgWDowFDBHo=;
        b=KACAlYQJ4ffR374JkBXfMkUCSz6yW/UFUFMfL5X8H9q/vxnnExhUhAo8SrcuewewhL
         OVjX0bH7JUGzlX3dd6smuGPk5++1U43KPhU74dA7YF3rbFFWmiZ+3DDm0X32Hqm6BDXg
         Hojnmk5g1qBZDxilmgMITZHS4TXDL2orReYQ8Ftdsc6Aa6ubgmKNFbyJ9zYaj8nn7WGk
         LnakUEJo2gaYXh48OVd2p7Rm1HW2KLJ5bZSyszEagakz7SwuXCP6GlUyZTCXvlsJjwmh
         wPFKpuY9MVroBk/Iqkr/ee+gVAju8En6Yj9Y12+CGlxSOmzfmtozAM4GmqLWcBdVM1PX
         TNeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146225; x=1798751025;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X7u2zBGB+ksicPRvYP+gkKy2IkEyCcZnVgWDowFDBHo=;
        b=oF6jLhjVq64i+1yu9Wj+cyrGrpEnUKswHcywd4pQs3i1YH2vvQ+AX8oFtcQGifuZYI
         j+XaMoAZCgXZTg/nZQPgND9upsL9MoPw0Z5dOlxZ0JftdLjihlVqgjNy489NPWKSeoNW
         gMnjA0YZLBnWgjRAWdEm0KcX+yUvcMYUkXdGzjzKt5QnqQa8YmHRwMvu4d+yq5992VBS
         hRJ/H3NcgR9oW53Z07sAsbPAugudOLln8hL9ZnWW+vdVWXjw3btP9sTqcRM/Gnj3YOj2
         gwVQ8TPSuJWuYJ6dKfHZ8E5hyYa54LueOE3tlwGfeHW7Yef/6a+/6RnOIGktE3Pxp4p6
         BAUg==
X-Gm-Message-State: AB4q+uHpWUQJ7/f5TiRCRGxYLLAgWlSxjYmoFgxqnqH0PliMDybSDW06
	PE6YPlwgDyFJFolhfvhsqTYv6I6WNBG1r3IhQk/Yc0D7YE2+DRkm/L5CCXYqVg==
X-Gm-Gg: AZFdTZfWk/FG1eXUI7Obx4wLspGYxiiL7uvSygYYotEHC5JQ4e7dA4lsvXYyD3bnj28
	Wm2DZpvu1ssgxUk2cHhWvscIJent5pgegxrpbdm331mZZy1O7wSmCrSe/J6ky570mFvZwIJdZFV
	KJhxsPN1mkBiuEIWtVMoepCNU2vo+dkY45D/lfIJHodfkhVXn5XefmmeqGJAcryiqN1svGcpMxM
	hUijyyZzxtaiK90XToApUrGIEyQ/+Ip9sQxEloRgAeBPiNKPG7uzwStLk3jpMNLO/EF0MvrhpyO
	yUqKSv+9Z0wqePAjwPlimUPkKPWfe4E7ucBpkbtjlaMeSYH4QK/EjMzhKN4L+YRAC1kUo1YA2i5
	nNM0lRCQU8Rp2XpGMoNVSYn5wfO68IvY3ueHrcn6BT5ezsl1u5MAVjyJfJZdPjWwMHIxu394Qbt
	kHJvj5zxp9oWr0JEMMj/h7KOhLIMQsnzlLS6IJDpusgh7AGvUKDWFteOXthsMgQRBGicfNkIT2X
	zLQm46+yNxTV9/CTJsOJaq45TaI+JvGCCHp657//WtPRVsZbsjpf5RLeM40Gt4QwRDhs+fVKw/c
	G3JXGHOGJA==
X-Received: by 2002:ac8:5c92:0:b0:560:23dc:6065 with SMTP id d75a77b69052e-5608c9b1398mr171108051cf.25.1798146225336;
        Thu, 24 Dec 2026 13:03:45 -0800 (PST)
Received: from [172.17.0.2] ([20.172.192.244])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef423d7sm141189016d6.36.2026.12.24.13.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:03:44 -0800 (PST)
Message-ID: <6b2d88b0.bce29d3d.30586.16de@mx.google.com>
Date: Thu, 24 Dec 2026 13:03:44 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2989994960375938184=="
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
Subject: RE: [6.6.y,1/2] Bluetooth: hci_qca: Do not write to the serial port after it is closed
In-Reply-To: <20261224180335.3999269-2-arsenova@a7snv.com>
References: <20261224180335.3999269-2-arsenova@a7snv.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2989994960375938184==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: drivers/bluetooth/hci_qca.c:2123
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


--===============2989994960375938184==--
