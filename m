Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981133;
	b=hVmibnMEey+LCILgfb2tMB50Y38BQ0JgLmGw/deVQlUPIwFqs3/e7sMKxD0m7OvWJgiN
	 Cwfq5tsXu5BDEy0dNH/rrR4rZiK3Z951jJry6eT4HqM55kqtr04NmMz7m4GiIw2s8S6zm
	 C1fsgOhhgdHxg3suOlv5B8EpNPZz7ibuxcrQU3n35BOaJisQsIuk8l3PC/Yko4XEzlWRu
	 iCEeHsjmvgBWnSigOHV3+m4ljNnBdLbLu+Pf5qxO97U3TwxKZThxvyidHHk78I7ZqX312
	 W+LjrNrVI3aoi/bvYQx1lY9UxNzT9JP+paBX3KjDNvCDO9H1OXg/gFsd0EW/GRB46JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=04P1mnA0Cixy9CV9apnXGNDIiApLqvevW85hhl88eRM=;
	b=expd3/dupQJ4lYUlz9vAnzJff0tZGiMHOz9RM3DLH3fki8xglR9f4NKEkh5NRuh6VWva
	 8qFy5672lkRqGwy+FGhhOdgVADCDQlaCvH/JUXNpFuNGGhqe8YZDBMNyfP4IVAJ1um8XG
	 yU/hdIFtZOwRAXg+QIhRlS7YbpWvcrmjAUi4NjWfmulknGnCU6wwdlgL7dJlbg2VuhU4x
	 xnabdI+ez5ks5KPYX5alnnWCnGoHTYkIzgQfLXYycezwm+5x55TRKcLLtOvH2dr9bQWQX
	 FcBpnfituDNRtEbuMz+0rtnO0uwkIU1cCyibkTx0rClgDWpSTQdpAHnIU0xND8VoHag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jM77XJov;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8553606A31C
	for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 19:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8553606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jM77XJov
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f06ff94acfso44512415ad.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 11:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981132; x=1796585932; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=04P1mnA0Cixy9CV9apnXGNDIiApLqvevW85hhl88eRM=;
        b=jM77XJovTdhi5fJJjiz+gC0urGqUChExLMN1cs0IhVM/XPNvEYnmzmHtUIXNSrb2Gc
         RrMFmmnbpagl/qAohx7E6wNHTIIEdq3eeak5v5Z1CVMPy967ITPRRgaHt6Np8TokTeCa
         oc0BcyCGH9NC4JcOX6n7AO4t3UH81EWRZPMRw3XezGBrYYEFGa8Bmv0yxkx2NCVJABuc
         aqkQJNDVgMzpBSEXRMiTQXyyYwRGhex+iXPGzLlCnM54RSN5VFiMHsy3a+sggTVCJw+u
         tgEd9hVaJMXrnnEMCLthploT7I1D9b4c7mIyRbyCu3B66dxd9MxEuFJkLONR4Y/22Doh
         zIOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981132; x=1796585932;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=04P1mnA0Cixy9CV9apnXGNDIiApLqvevW85hhl88eRM=;
        b=eHB/IfpPl3QDe8BfSdcIe4t3SQRzuQeNhm9BK6YTa0lQbk8b+9pJbjmkztE7VTWROb
         DAf0Cen5SF/GqrclxzWRR6HHs0StEQUKio4YcroUcpQq7+ZOkdBCnzLWb/FkeKcVP21o
         4DjInFFQqjVoDUN0COzbYZUh2xj0SVfLnrniQS/bxGzHeVFqifs9U9ETsUPjE5AKm9Bq
         0V5H9Ev46HO8ilVnOhitexbfzlxsi3bI9F+xbozVs3uFnC95PnalqzjMXhi8k+tZr/1h
         kzZUBEkd0dh99m/KDiaameH5Itpet2tQRhWlGUUJctf6koUMjGcS2CsYhfTyu9gA2Ey2
         BSiA==
X-Gm-Message-State: APuU4Z9NadiukShZ6FvHyn+1kL8aXKPNzr6JMx3A3orJDQiTdd20p4DF
	HilGvywX2w3dxnp5FMLIY3w/WXyctkeC6dQ+vvw7JQVPUbSK5Tnxq6evD5wmZw==
X-Gm-Gg: AZFdTZcKzpIwt2m8BRtfM8dd/lmke+Ai8NASo/e3//+hIT2RcRWipYvmxoMexvTH52I
	nqeBud5elSMleOKFifPmFmN3phrL0WgvDDzLXS2banhMKxEPJBzDxDsDZpEVoQjN8p+0S+UXlPr
	aeBUzsuWmka2HA0qmM3wSop74y+VCdNvrDl6/dKPN1Xl80b98vsoZIVXU+C8zYhUhKUBT2Y453i
	ybwtJXnSYCIzKmfNstC1bjCKH+ZSrDEwn++kf8IMrOeLgetFUrONW0qFOOCFfg1OTON0ZLrriNU
	P0Kw1aRCW75QbcxUnouOTfDhH4vNUoSq+FXZAIsQiLmpZ2dAGC5qauWgUTbM/tISgngRNMVEauz
	rggrqs753cGjIdw4+ZebM3m/fgnBM/LKpwpJP83ZlCRaxj9v7d8vvpPLIRYfpQwpdUgalsKbzHa
	TRZZbtoTBHGKpicUs/ZY4G4WTlIodabzrwG+/vbdZTz67gx2fmcLvIedLZzva+QK+ZjKbUBolXi
	AMPRx2/ktylLYrkD6ffs50+miCJ7nTthKXBeg4Tz+B4VtvXmFC3NH3Nbih+6n4kKB+Ht+663sw9
	CDSHRblkzIt5N4jx+Q+pzKqs2NrlxNiFuX1LJhQp
X-Received: by 2002:a17:902:e811:b0:2ed:3f47:96a3 with SMTP id d9443c01a7336-2f03f169628mr324271915ad.42.1795981132261;
        Sun, 29 Nov 2026 11:38:52 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-145.us-west-2.compute.amazonaws.com. [3.42.157.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07d6d4bddsm123965675ad.62.2026.11.29.11.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:38:51 -0800 (PST)
Message-ID: <6b0c7f4b.074a6d7d.1faf56.2bc3@mx.google.com>
Date: Sun, 29 Nov 2026 11:38:51 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7474664126980562371=="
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
To: linux-bluetooth@vger.kernel.org, frederic.danis.oss@gmail.com
Subject: RE: [BlueZ] audio/hfp-hf: Destroy MediaTransport1 on codec change/disconnect
In-Reply-To: <20261129184749.152063-1-frederic.danis.oss@gmail.com>
References: <20261129184749.152063-1-frederic.danis.oss@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7474664126980562371==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1225941/

---Test result---

Test Summary:
CheckPatch                    PASS      0.26 seconds
GitLint                       PASS      0.15 seconds
BuildEll                      PASS      13.18 seconds
BluezMake                     PASS      202.61 seconds
MakeCheck                     PASS      3.00 seconds
MakeDistcheck                 PASS      101.36 seconds
CheckValgrind                 PASS      106.12 seconds
CheckSmatch                   PASS      182.48 seconds
bluezmakeextell               PASS      65.75 seconds
TestFunctional                FAIL      963.90 seconds
IncrementalBuild              PASS      207.73 seconds
ScanBuild                     PASS      698.05 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts11-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/2946

---
Regards,
Linux Bluetooth


--===============7474664126980562371==--
