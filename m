Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171453;
	b=E+HX4jAZ4+aQVZvJWmQDuF4Pu+eNW5O1/Oey3FVuCz9x7HEoBfvY1LAyOkZScrWKwLvL
	 7eIWUEbhfHv2pdKeale9AHgimn4RV8gQFw/RouPxMTh+KdpYS94Jq5jdAJ1dCgU+rnpgA
	 dYP/VnfPE0oP16/cUcZGRSouObWZ5Skc0bNf4rWtjCXOcly9Y8Tm6X1M9jmsee685KDSC
	 iXZZwuKnL4PXflI/hiNyuwDoA54DRzMVhkwJw/oCCs9bMPZtXzYZE28htyfWsQGsplr6r
	 CGF+x8TI/bnx0ioy97aV5b56cEtBEJLBPJgT2KU1C5weaA2Bu2TzrLTq5RXl7tIbwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=muFgUuHyzzcbCW6ZChtNOWg+6pRJ3SFr6m78eVVRZKQ=;
	b=FAZ1Vz5ZDrGDo8Mv8LrsndWoQ6bPbxGtInnSKSQUDX6sQgXSRh4+ndsnKIWYLPv3a+fS
	 Ln7y4fjeaBBtI1ZuN6qbmPMs995M+5F0+oLazyhCbjpKjUn+Mc3VQxkU5b4sn56YQ73MH
	 HA1J1SySm0Dxn2Hp4HLGGqBumLAZ0ERfRnGEMIcjGgxSZmrb+em2NFgy7gaNug6rfnJdw
	 uJvVJ3MOLr9XDBkwJJNWZBEi6682LZiTJHJpI0tUIZA+uIoTPbNXxg7qK5R/XSEPJhDqQ
	 +fd5RAmYxIT8GuiOPsTbcD3vIAkz/+dirLrg+ctdgZIsY3jJVfR31ZqKSl2dpCTrD5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RX3U9Bic;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30B4606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 14:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RX3U9Bic
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6df5e315bd1so2262710eaf.2
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 06:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171451; x=1797776251; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=muFgUuHyzzcbCW6ZChtNOWg+6pRJ3SFr6m78eVVRZKQ=;
        b=RX3U9BicIL+0kQ9FXDokjRA08HCJFOXGroL17FX39upAMT1nnUv99UKEzHauULCEZV
         uPr3/hdnzfpbDefj6x98QYCBNoBUy5Stwv2oMhRH1y86eVyV4TX1KRbZoYtFTnJR/60X
         TuDk3VicEFAlHUyWbaGltBiCD9n+CKasvlASdL25k93BGifC3rvyWjLNuVELpQme3Hlm
         DPcPoEe+IH/CoyuW1VTS1iAqfMA4vddR8F4uon/sqFMESzPWMsLln7E3jtDgkJ6AiaD0
         2tF/3jwFCx7O0gHG4DkT5XLHRmZ73YKs/htVvGFDzEPHfGT7qUui6AYwjJZSXEMpWc3/
         n+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171451; x=1797776251;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=muFgUuHyzzcbCW6ZChtNOWg+6pRJ3SFr6m78eVVRZKQ=;
        b=2vpYXZWbqH4p+MxEoXuQ2LMydNF06iWljXtfFaDRQEAjhlGFr4eLGMJ3CEeqCGK0CN
         uimsYMgl+Mp9QR0MEZUwlyXTI+mGkQuKV7LywHPYQM2vhrjjA4roLJjBihGLfUin56y4
         bb7n7z0tt6zkWwvnjrKLe+Z1lvDrGISc5i0RD4IKRKhOsNRUfjY5CnXk3IoZZNApcmra
         fXPtkh2d5B2L3Dw3FbV5HNfjdrmdKw6UqQJVwoCutF++kbez6DYHtty9UmmJvz50MUdk
         bb16fZFMHnTAhWuH1lU5PLI5TTsTjetcdB6Ab5cmKTPsstX4DoORwZnTGCC8Y95VI20E
         ao+w==
X-Gm-Message-State: APuU4Z97J/Tg5vuwQPlYuXwNa0b/fVCbAeQjNakwysrbDkjmGrgtdNPr
	lGpVBIUOWTDRKCtLHV9B3PJljKGApE0Aj2IIukegEHib9cfseSHUtKL97YbCzg==
X-Gm-Gg: AZFdTZd2tAh/whcpg5JfrB0whnCiqzHM3LYOVbLTRp1FCbqCTlr78EmqDO+KvD0jmzT
	CQ2TZ/9npC7UyQqWn5j8G5ulBu4YxF+8bRLfrRjs3cjuivUaTXA/MtWMS9Qk5OifFuos/o9pPvK
	9fZJsSV4c48hPWj58KpULwdexkNE20amhNbFQAdtnhfUBiP7YjNP58Vtu0DXiF/KJrcXTQnACXm
	sWT1qjK5ZJFBQtYJ3zs5/Tl5brX4J0CeTzlXfb0lUCExnN9VPcMYoVLhGOO0L5UdZ+rAIsxFHxs
	9+yHP4jQcqvWkrbpX4MccOBCGS/HrgMByEx5T+66Huj+WCg/eqYb856F0ipSo2k4rn/76uFcf25
	AgZl2d/fqRxCo67N2lQTKQn6Lvn0qn4ZFXKe6mgwaSZd8nfL7m84f03dvinCR83EGeV5/Wzra9P
	aRp8atzMqc8QQHwTOfm3Az3DcGKrTL6ap57+vlcpmqgmzOmnOCQ9QKYZYytLebyoy6H+M0QB8Tt
	AgUzkhu20/Dl+9V2yhDjT8II73s1LcODcu3VICI1B08RFoz7IFRhaYZbdXFsWQ=
X-Received: by 2002:a05:6820:f02b:b0:6f3:61a3:9b46 with SMTP id 006d021491bc7-71c5fc3f2damr3589033eaf.75.1797171451599;
        Sun, 13 Dec 2026 06:17:31 -0800 (PST)
Received: from [172.17.0.2] ([40.74.204.247])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c6a0cdcb3sm2004865eaf.0.2026.12.13.06.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:17:31 -0800 (PST)
Message-ID: <6b1ea8fb.6b960c6a.2f4dcd.b7d6@mx.google.com>
Date: Sun, 13 Dec 2026 06:17:31 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0176635331855650563=="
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
To: linux-bluetooth@vger.kernel.org, kyle@maclean.co.za
Subject: RE: [BlueZ] client: Report waiting for bluetoothd
In-Reply-To: <20261213125649.4cfa909029d2@maclean.co.za>
References: <20261213125649.4cfa909029d2@maclean.co.za>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0176635331855650563==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1241919/

---Test result---

Test Summary:
CheckPatch                    PASS      0.38 seconds
GitLint                       FAIL      0.25 seconds
BuildEll                      PASS      14.20 seconds
BluezMake                     PASS      181.14 seconds
CheckSmatch                   PASS      189.22 seconds
bluezmakeextell               PASS      66.25 seconds
TestFunctional                PASS      920.58 seconds
IncrementalBuild              PASS      190.59 seconds
ScanBuild                     PASS      615.65 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ] client: Report waiting for bluetoothd

21: B1 Line exceeds max length (98>80): "  base image: ubuntu:26.04@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd"


https://github.com/bluez/bluez/pull/3040

---
Regards,
Linux Bluetooth


--===============0176635331855650563==--
