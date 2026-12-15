Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323979;
	b=DQhEE+JIwNOC9hwSOMoJelSyRRkAdiYToLJ9i2v1/PTuKd7CbK3MNlpPML81IE36UxxE
	 GkCGr+IvQIKNz1JPFjOT46Jvmw+2rQGh5EWeRk7Bj3rI7xLNsxq/DZzbuL4hZmBBfoMO5
	 OaHngMIe1r5NLLl774nGvesrfRFrmBae/4garj2Q7vi21OaXcAwYhXSDhn2S7AJcLrBL0
	 FY0YZSrJ+/YtsUlpy4F0Vzi0JzDfr+9ryrAjuFWHvwko/jmplXkS9Kz2+YNuPxdd8IqgJ
	 4dUul6uYF9rwo+YCnAck7jm3miLV6C0xs/pRD0c2wCYQbXzhoZ++y9xtnz5X+Kd1LoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=pql/SAEgfKg/2ltTFXpHX7tvbcrU2uBsoXpoVEW+4/0=;
	b=FZIEuiE07PV2SRvIb75v0yXQ57zYgvTBTSSV/nAiIUp37/RRlWTCGDtGlBcE+VY76tUd
	 9/GZGs12lNvHKl2Ph4cvlz+LDsRGQdtYEpnZXXTnXE3G8L9hoYlI85veMJRBjX90+mlWW
	 4tJ1fWQ2qdEl3Sz7kGLvcIDL+t5DCMdaQqX4g9ELtSrTwNcWqUKeo6U72kFYXTmfQIDSH
	 +Rd93M9F1VcZ3Fe/PHRMvykml4awqhGwSMMIrtf4D6t8g4gsQOhoIbdICv4VkS/kqo+IA
	 46q3ZFuDlM+j2YnHDACnbYCqxOA5wk35AIhFQxndJZRPqadYMY0pO+UT2wH+6siLQrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DR4d9Y3h;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CAF606A32E
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18CAF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DR4d9Y3h
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5361e313e63so4159281cf.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 00:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797323978; x=1797928778; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pql/SAEgfKg/2ltTFXpHX7tvbcrU2uBsoXpoVEW+4/0=;
        b=DR4d9Y3hz4ddVszrnFGjJSi8HCHvNnOs+zaNMzeXxcLIuC7x4lNty3NDcFIWwVBV+1
         uhLiQ1CZ2+Zb/nr/eqvTmh29Lk0XOW3FKxj7Qm+9t7p6XseIhQtguhBKo1k9xAvdiroX
         fd7anX3X0O35U0R703QsUWeUa7BRlwMCO8cKo7NkIabZh84mU78QBOmAodA5Qu6iRbKl
         AzEVE3ff9CKDau5GU3mXVLdWJ/2wNpLH4v7hG2QeKuQxYVkD53C86GvU3WNmzuqQtYmN
         Rbnim/I+l9PVX73WSMJQjhhDqSQsJmiy+l3mrZu003tnRq+Ka3A22Jx/1i5MQBvtnoFF
         X3VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323978; x=1797928778;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pql/SAEgfKg/2ltTFXpHX7tvbcrU2uBsoXpoVEW+4/0=;
        b=dDPXM2HJ7/8RFOMAG7KANplMdDVLhm87GEnFADsEIsp+p0q1b3CYQJv8uzfJY/Bqu/
         IyzksfH2erAn2uVeZwmHaUDbcYCVutkValPnXTA43MHLtqMNhRD2g+VgQCOLDgFDCoaY
         z/WcsovUiZjMQEZmCIQQ9uRSYuaOSEB0u72frozGSn0Rjt/W33u7QJXPwnGlfUffPcf8
         BpU14pzvdiTBE1R0/Pnaeq3hTwE1fc4hQ7TGY9YK7EQNgfAwyRYocWQHB/aWuCPCho77
         j8EgpUzom9oxjkxdsn4WfBf0MIB/cSskNox6crxx9wtz0TLYTbNyKoRSrl1JKgdms76A
         yU4g==
X-Gm-Message-State: APuU4Z/Cg84v/GdmG/xzBAA0vQlh2GiH4IA2Qo9Y7TDAsv0oA9RdXB35
	O412OQ6FgmR8y9PZAzob4lkqIGil5xr8dje8gSQpxBfEBsXEy5YUhgjkguwscw==
X-Gm-Gg: AZFdTZc93kZf7rAV49NcmY5/MB8PYnmP53LfQi1xUcXTUnNoF5E1S/dgODV9Qe1yzFy
	iKAT4nPF3bGT6u1V3d8aHaFg3JncjCmRzFbZYYvKRCsKw+vO2slEBhqqk6uSCB/yPVRzyTKs2Uc
	n05dqh3M8bt7V3vQ10PD5aZuLOgc7jZ7O8+COBUxrWR2onpba4lOl0/nsuavgfoSnO+opDlXxOi
	uuxyZZBC17SYmJnNfK26EIxjdhBhTACdzPyNLaYQRXJvDroJjsLPdShPQDTR9yOlpyGhP4ldr1M
	MtrTmGqvsLD3KWrT4iyh8AhZ0inFpgH7N2BoQHHVfEnjCgIVWdCD3Nq0ZXu92IX6FcQOyImIjSl
	6xnsL5tMpkPJhuj5Dz28E8G+ReZuEd361yLwKsIns/gjoL6uqa5vxrp2lZTBPS2/JRumufD2lQo
	bJNGCe02nsvf3EfcMTKDDYmOk/pXXouAau/QsWMq1/r0Y3TrIaut6qLmsfxjXlqrRt5F0tduXPy
	KujAmDMcHNPYc2VgUmdAgmHcF2z4/rB4cEvemNk80HvvymfvCQiW0LKKU/yibE=
X-Received: by 2002:ac8:5a0b:0:b0:560:357c:e2fe with SMTP id d75a77b69052e-560357ce517mr6695261cf.10.1797323977914;
        Tue, 15 Dec 2026 00:39:37 -0800 (PST)
Received: from [172.17.0.2] ([57.152.44.133])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603305ec1asm6937401cf.3.2026.12.15.00.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:39:37 -0800 (PST)
Message-ID: <6b20fcc9.716f5c2f.183a82.b9f2@mx.google.com>
Date: Tue, 15 Dec 2026 00:39:37 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3973015318484999310=="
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
To: linux-bluetooth@vger.kernel.org, volcmen@gmail.com
Subject: RE: [v3] Bluetooth: btintel: Avoid completing an exception dump without payload
In-Reply-To: <CAP_gZfKz6hLTsYB2r+32i3FYnRcGL+v12-MnfhHjsokRBvnQRA@mail.gmail.com>
References: <CAP_gZfKz6hLTsYB2r+32i3FYnRcGL+v12-MnfhHjsokRBvnQRA@mail.gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3973015318484999310==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243364/

---Test result---

Test Summary:
CheckPatch                    PASS      0.63 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.30 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      21.68 seconds
CheckAllWarning               PASS      24.80 seconds
CheckSparse                   PASS      27.14 seconds
BuildKernel32                 PASS      22.58 seconds
CheckKernelLLVM               PASS      22.33 seconds
TestRunnerSetup               PASS      517.44 seconds
IncrementalBuild              PASS      20.93 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v3] Bluetooth: btintel: Avoid completing an exception dump without payload

1: CC1 Body does not contain a 'Signed-off-by' line
3: B6 Body message is missing


https://github.com/bluez/bluetooth-next/pull/1374

---
Regards,
Linux Bluetooth


--===============3973015318484999310==--
