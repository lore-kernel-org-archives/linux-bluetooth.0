Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394813;
	b=JQ/LtBayuP4Nag93v508Inkm1EzbGWV/jmMj9eb+ca2RJKXBPQcjwvmkV3KM1LSs/j7d
	 7Na3Uxc3NfidSgSNtutXvbBkdN/yXNl1IG5A4e2X70fRr0n+3uI8XuJ8bWp6zU3HLJZVw
	 zrW1VpgPvOOaeCAAoJjMc9zCTH8dvZk6ND0BjMpUksP/UIfWkeWkPScuBEtYdyYq/WrFQ
	 +tzv16NKMAcTdQ9oNMYPrQy0v5S5mqOYfEOBY6W7Zrxvaau5eriVFYirujblzgC2V2bjl
	 melAVQUhe5iTVVpH7dPep5qN/vIKYyWebjSyM4P+WGXR6BFvz1Gqg4V+3Wa4FsRC4OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=QabNWi7iCxjHVVpw2sT+TUdJZu/WvsD4ClPhdYbQOMc=;
	b=b0vO5W+rUA7GWMYZtt+Mi3dI7TZuIg+Bnyh/R4RD3IsPcH8gMnGiCLG7LVJq1p0F+PLC
	 1SFSaAWHUrzn2j5usDAaCm6X5NPB9n/DOAPCDjk6u9zEP4fnge/E/DDfSU5itS6WkJ60N
	 Qv35wdmYaCz/PLFErRMRwMed0DwNJBYKNac5DUOS5O4KJEhXcnKOKDWB1K2hTG86/s1gg
	 OCEnwWhv47Bk3Hnc369Sm7KRYjfR93XdJ/wXWx1whJrIiiCTxC4nRJv1NtDrd0DCP5C1n
	 AxM//3Xmx0nIv/mK+5pk6acps8PB33vUwFxkCszHinBD4HXMUMTkSxvSmav0DhCKPEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=veUGnn+1;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACCA606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 04:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=veUGnn+1
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so691103a12.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 20:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797394812; x=1797999612; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QabNWi7iCxjHVVpw2sT+TUdJZu/WvsD4ClPhdYbQOMc=;
        b=veUGnn+1zmdGHRoRGxXHmwD1bzXJxxD4Q9+y1nNZ1oAnWWpj1osNb+l0s6oeGMSjIn
         oeswTSFpPTX4RI+Qkv3XSXZ9kMqqxRR5FBtp9+higy2C00TOUwTGhYi9soVO11VBocHI
         4i157tU8rUKVVsPkycRKdeBbplquSS9PPvFhQPwFJITWLVD84Vi1NDmgvF5/Xi7ILse1
         vjlQIe8WXzvef1PMsjH8nXLUXevgskfUdAgmXK46RA/bRvTDieyPEmItaqnktZlSJGc1
         QHYeBylCneBgwxgkmoHTpbKC+4Jw1z7qBknWEP8EhT7rNDKSsmfkw/w3XWOA4NfaPDBe
         vslA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394812; x=1797999612;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QabNWi7iCxjHVVpw2sT+TUdJZu/WvsD4ClPhdYbQOMc=;
        b=0CLrVdvj/pVp6SwJszXi6uxV5jVQc+YyAYnvuwkr7n/HZw17jf2nzo0NyCgrZVsViJ
         b2PWCE5SyLHPiwF/f4HOdMQkY+zcw9bHIE+OdjvAvEF+EGV++0mKsmeLxiehRWya1qNS
         Kl2fkQc4D0At6MDVb+WSd2ykLjVxURoiv83UKZq13IPJfoeuX1sSwR9rZxHwaWFJobyR
         RI8NCu8IdHAHBeH0LiqUdmSencGwtL8ykAnqIoRVSPx2ZXeMpRit7gImnj6B06gZq4CP
         AzVrX+pHBKZw8ztcc5gpo63EZsDq3AmskrAac85sCE12rAg4cjcj1y/CeLGl3txqxFf7
         DbcQ==
X-Gm-Message-State: AB4q+uGYvZd8NGWy+auZGspULX2sFEdmtmVKo5L2OUuZmG0aJBdCM6wJ
	Z6/2oPLgj1KpYINlRiJx3Df2J7usLu7CxkTMX1uCwtwIKB60w0i7BaOKW7uyOg==
X-Gm-Gg: AZFdTZfSLzqcX20tIsToZfygsimkJJ6nqB4E1ty2M+9W76benRt6t5c1pDsLgcmK08I
	exJ/2gA+FqMzGCcmbeHrmDrRKmKctWn6mAOh5I4clujso9LKLjtEH2rHIGdwIGGYhDLJA3K6R76
	UCRwpnJFjTh+fVvzPUuwDOR1b4drl+duVIUWQoiDV3bW0ktzXFI4uW3SSkOpAGpjFIRzgdKD0Pp
	F8vWAn6k72mGLLp5sxB3uX7I+dH+5Cy+9/mnc/mt3nfPPdgXIVK6ZcGfERFenqRVdt65URZW75Y
	pcQ1PGL8DMd5DUrhMK7p5GNlUKFcipHhBZ1+3vObR8HJfsP6MFXPLKNzlYkwl8h9OIGgr3QozUP
	26AtyG3wQQ35Rk+lqZEA4E/QK7mG3gYabmb3FUNyxHLo+5P/0n6ZERMmZ+Lz9/8v4v0V5gG++HG
	yKHDlyCvTq71UreoTo6lJ8nuDpSTiTSkP09On58NQC2hsjW2SjCewWMmBWzstiX7NLSGIc0sAXi
	GCTm0PnzN+mV5GCfaNSAUO6Oz5kPh/+Q1iCKMg/z0udgtc0x/o9l7MyKsuWNc+PaVBAaDPhEg2W
	I6o4R7HBaYeobat6oP/R/qHSvqrjeSE80GBl3OUgBkquwjI1VGhatS0hGwxuGg==
X-Received: by 2002:a05:6a20:c885:b0:3e2:8b7b:ba77 with SMTP id adf61e73a8af0-428301f5687mr1229640637.21.1797394811897;
        Tue, 15 Dec 2026 20:20:11 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-135.us-west-2.compute.amazonaws.com. [3.42.157.135])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d89dsm1085306a12.4.2026.12.15.20.20.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:20:11 -0800 (PST)
Message-ID: <6b22117b.41f3d8d6.27a9cb.7d5d@mx.google.com>
Date: Tue, 15 Dec 2026 20:20:11 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6479727796900999423=="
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
To: linux-bluetooth@vger.kernel.org, info@jwillmer.de
Subject: RE: [v3] Bluetooth: hci_sysfs: Wait for setup to finish before system sleep
In-Reply-To: <VE1PR08MB52471EA1C8FA0BE9FB103DDBD55F2@VE1PR08MB5247.eurprd08.prod.outlook.com>
References: <VE1PR08MB52471EA1C8FA0BE9FB103DDBD55F2@VE1PR08MB5247.eurprd08.prod.outlook.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6479727796900999423==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1244194/

---Test result---

Test Summary:
CheckPatch                    PASS      0.56 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.15 seconds
SubjectPrefix                 PASS      0.04 seconds
BuildKernel                   PASS      20.18 seconds
CheckAllWarning               PASS      23.02 seconds
CheckSparse                   PASS      24.05 seconds
BuildKernel32                 PASS      20.10 seconds
CheckKernelLLVM               PASS      20.23 seconds
TestRunnerSetup               PASS      475.85 seconds
TestRunner_l2cap-tester       PASS      14.69 seconds
TestRunner_iso-tester         PASS      11.67 seconds
TestRunner_bnep-tester        PASS      3.09 seconds
TestRunner_mgmt-tester        PASS      84.61 seconds
TestRunner_rfcomm-tester      PASS      4.39 seconds
TestRunner_sco-tester         PASS      5.40 seconds
TestRunner_ioctl-tester       PASS      4.44 seconds
TestRunner_mesh-tester        PASS      4.42 seconds
TestRunner_smp-tester         PASS      4.25 seconds
TestRunner_userchan-tester    PASS      3.15 seconds
TestRunner_6lowpan-tester     PASS      4.33 seconds
IncrementalBuild              PASS      19.36 seconds



https://github.com/bluez/bluetooth-next/pull/1382

---
Regards,
Linux Bluetooth


--===============6479727796900999423==--
