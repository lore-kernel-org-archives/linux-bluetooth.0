Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205798;
	b=KMx79z4sZl6wCxH4cxNcNFHghx8nD4PVs8SbLz1y87JTWQgkH9UOtcVBjWNoSx8styWi
	 YJxbin2W85BchN5hSF8l/HateZ86bVJOT4XGXOJOHQ5t7O/9WUB/oH3IxvWCSTdWM3av/
	 QxXNTFmxQpqyXcT+r9NTJFTk7N92BHTQUhSZ/ViimCtdA4GmrgiO0kAk4PO3fe+1ioq7n
	 otr1HkQK/OMNvHyIJ8d2n5ynLp/EHDoC/ifqiffXSbrV70qKlFqo44e5B8p7wWCvrdANL
	 HxMV5EsSiCokww7GWjS/CcgsQ9tSsougSV7G4Tdw+N2e8gdQqiF8PJl9WTNesMm9pgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=hHVCMQ8YblAValXOS7MM43mRCBR+1B2DaVij9BIbjHU=;
	b=tqvIWzeaJ/cmXseEK6Vu7X2n41TWnXFZiV7DzcECwRrWyX9M/0uHOGT7CkqnL/bekdXB
	 a2kjD3e01PamBDzBD0DH3hWqfNhT0qimgiuDxi42dL5lDRExcLTaSebQ0AAqGJpb6u/nY
	 MU6yYUT7m6O91Bfomoq+1JGbcV1hSm5CqxLe0LxYNxfUAVQMJ5b4+3W4ZJ8XZ8UdtXSJ2
	 oQ/+g9fFO87mZ1JOYLy5RX28xWXrUhx+iH2R2MVS+xnVJPCt+NbiGxgkC4HJaRRl+6bB2
	 aoE3rJCx+1WMG448ZoTndcTCRYMmj8n5wPgl1IFgvzrDI10a/uMPqV5pMF3/SH95g2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCw9YjjW;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3CE606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 23:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD3CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCw9YjjW
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-53ec2cc397aso1613226b6e.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 15:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797205796; x=1797810596; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hHVCMQ8YblAValXOS7MM43mRCBR+1B2DaVij9BIbjHU=;
        b=sCw9YjjWjyOFgzjw1fQjrT9QAcJV3mzCp1WRlHXQGfzMUUqr1lJM/mUPLJEKoDdqFy
         idhknWRnjHSFYN2wT5olSJFDe15jC539QmE5CXESTcVoiWb9aWLEzQ1dCARyD6v1TS9i
         Z2pjXrWCh3KwkhAYjfPJ7mTUVmbTjhO++1uzWnn1BjVpS7pR0m7heJ2bGOgeGY1lIUVH
         eVcEFh9WYua25huU9jBsTzQ8OLLkcGb9SEjnmRLNr1x+eFBxfLCnPK/PKcP4NG5BMCiM
         0h+/vuRgFRFYli8LMJnw2dMWqSHXUCTgRRojWBVhzNGCnhmljoOSJY8xU7uOvjNPGJDK
         JobQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797205796; x=1797810596;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hHVCMQ8YblAValXOS7MM43mRCBR+1B2DaVij9BIbjHU=;
        b=MCiCA2Onxjpy05Pk5lUjoNZVDbrsYLb6fRN0+u3WZW8BOaoPv7xV9sg3TVmoCYGgfS
         cPj23x6mwsUsEPhi3JMnWHulVfSu5LC6NC4Snl9yNFDzeiuk1rj4rJ0yk46BzDyYCluQ
         nVk+duKz/9aO45kRRKEc8NKUPlrlhSJ2+YW55EdM2HKZ649GLjczgsjqjni7m3nLVdRk
         RR8z/OVlBk7ekGa+7Eovu5eBgkufq/k7wTieecpTZfBt1P7YORqAQHQXVawIzmFSNtha
         Q4mUkUJtEpcw73dUoTf5J6XbkG+y/TpHHMQTG8AlvRhWHRercQZb0x7+ZgsjgQ7/3vsd
         r09Q==
X-Gm-Message-State: APuU4Z+vwGR5o68TNO5o3tZyfSvz59S+ba8hak3DLF3wWapCqe207omf
	aG/Xh0SPnIZv4uiI7bkmV0TouGVArkZHZjGXFs++Oei6ZhXQqkZ0uQpZkCCFfw==
X-Gm-Gg: AZFdTZewSpcD13a55GT7NjrIv1g4TMdr7xBhJqeg9fw/Y0o5hWlObnMLXqCCN757T6z
	mZTJ9Ydwsvd+OXQSMYusDQkBWCTbigF7zGXt+z7GPVrUucA0aDWpyzjAUug/1dwrLs94PZFKWGu
	vyDCx9ssyzzeoiMOn5NtFwKWj+CH64ra5q8FwRdhPpZaHJkVF6QmNkqG/kZvaOw/i4RNKmiYKMN
	2en9IkI4wI2rMCnRp8qoNTyUJN5Yqt9FUryB01/r3tiDu5PqaxdCYU9n87bKzpOgDhyyeG2vgc8
	IsLSGxZALQ43Uk9Ia/qWwgZpm2Plg74i7RnNwnQ7xfdpwL8UhFhd5K50C55pp6Zv9P7yoAK91G/
	H7w2Dp6BpjwMWoaKVnFs+18n5Y+BLF+WBj3A+8dPhZvRWMFpd8EO6T/F7odgn2WXacaixqxfTvz
	I7mu+0+hD2uFnTqOItuFsRQOCyUVDCAUxdd9eJmjCSYT/rz0nmjdYne/2X4oMsakptFv4IaWrls
	Syq4od2bttsj0s9CWTd0fGemQMzJ9t8tYvm9xXQY3Xxd1FM6WMCNO418Pqm5dM=
X-Received: by 2002:a05:6808:1993:b0:4e9:df3c:c45c with SMTP id 5614622812f47-57fedc8de5emr6775264b6e.19.1797205796501;
        Sun, 13 Dec 2026 15:49:56 -0800 (PST)
Received: from [172.17.0.2] ([20.118.253.89])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe712f71esm4458666b6e.8.2026.12.13.15.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:49:56 -0800 (PST)
Message-ID: <6b1f2f24.5f2b1e0d.cf222.bcf6@mx.google.com>
Date: Sun, 13 Dec 2026 15:49:56 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4783905468799186204=="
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
To: linux-bluetooth@vger.kernel.org, fernando.araujo.057@ufrn.edu.br
Subject: RE: Bluetooth: btusb: Add URB_ZERO_PACKET quirk for AICSemi AIC8800D80
In-Reply-To: <20261213-aic8800-zlp-v1-1-0069d8d1fbb3@ufrn.edu.br>
References: <20261213-aic8800-zlp-v1-1-0069d8d1fbb3@ufrn.edu.br>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4783905468799186204==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1242249/

---Test result---

Test Summary:
CheckPatch                    PASS      0.54 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       FAIL      0.25 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      21.34 seconds
CheckAllWarning               PASS      24.36 seconds
CheckSparse                   PASS      25.63 seconds
BuildKernel32                 PASS      21.35 seconds
CheckKernelLLVM               PASS      23.46 seconds
TestRunnerSetup               PASS      452.53 seconds
IncrementalBuild              PASS      18.51 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: btusb: Add URB_ZERO_PACKET quirk for AICSemi AIC8800D80

39: B1 Line exceeds max length (83>80): "Signed-off-by: Fernando Victor Oliveira de Araujo <fernando.araujo.057@ufrn.edu.br>"
50: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1367

---
Regards,
Linux Bluetooth


--===============4783905468799186204==--
