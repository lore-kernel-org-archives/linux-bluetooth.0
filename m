Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.69.30.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837544;
	b=LdnHQsNMSBQzeyhu5m7OxVOM4I8Cwv51YQ47mLgB2ywJ6d3FrdpuqRaNUd5ZgCxoyUHi
	 1c10D6X4RwLYOBxnO2CiC1O3UcYPwYo6db+Y/aZo0Ea+scUbyJ7/FHJqw1I9C68WtDGKz
	 qm8ZoPhqnCfMey18g7SW5rpAFbfsWyyOvQjMLzVKZLA91vwqAjUoPj8QuhJ66QEmqh1ag
	 Yf7UjCm0lxb9vjyDnLdbCdwXqUlq8We8ZketD2pB9+Ru/UDXYEYjUWC9Wn5lfITiraxCu
	 3q+LU8stsC4w9yEEcpt1FUIWP6MeJh72msNm+SjxuMiKONKbg1opJxeiJhB6U4M7s7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837544;
	h=DMARC-Filter:From:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lXdXLrxF/JEpGBYgz3FHliOtBBK9SHbVMASlwP5gvRc=;
	b=ukWEkByuaS+Z9ESNn8UL01qMyBd9bp9Budc8TeHuqVfC8pInD03arZrgu64BUMibRWlX
	 sE2ZmTl2GnQn6w1YvYZZnuE0nMPq+Mtiw/kujIMeMG3I0+u9WofTmut/kW9qZprJJ0JwY
	 N6Etn+HCDHzUzfQNSOIclqIOCPqlNCPJ7RZMhXXt0RiyhCgSkhTC+8wnHf+BQrWglJZIC
	 zVVUAfu50gscf7i3Jd0ElkRSAPT5aQcDxAfzSU4RXsuybX1vlA5OYxV+kPBwIrqqeVLDM
	 tQNgRcTvndFxZm+RPgGlzP3o4vRmVsbGRTESkJdnBrOTF6ILVYiAOY3LMsN3jCago8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=freenixos.com;
	spf=pass smtp.mailfrom=freenixos.com;
	dkim=pass header.d=freenixos.com header.i=@freenixos.com header.a=rsa-sha256 header.s=mail header.b=LTnk4p3F;
	arc=none smtp.remote-ip=54.69.30.187
Received: from mail.freenixos.com (mail.freenixos.com [54.69.30.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F8D9606A69F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 17:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F8D9606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=freenixos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=freenixos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=freenixos.com header.i=@freenixos.com header.a=rsa-sha256 header.s=mail header.b=LTnk4p3F
From: Hex Lindqvist <hex@freenixos.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freenixos.com;
	s=mail; t=1796837536;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lXdXLrxF/JEpGBYgz3FHliOtBBK9SHbVMASlwP5gvRc=;
	b=LTnk4p3FFsQOzeRwAes3qDHF5eLyUmz2Gb2ozSPObuUvJpBeMXlGAT/CsmA28rxDEXljlI
	u7IuUSBSWNbU/ZiL7GmPShTfAQQHYVSFbxirLqKNJ8B8TGGT0eNGOVdeILE5HJMS2gq/m5
	OASTxYHr7sUPP7leixbbUaH+x5uWFqSifQKUMWNS6DPpdU2xIgt+bXqYRek++tlSXN83oY
	+6s8/gIugJI51H9tjYtJwRtJnDBrv7PLpkMwE+11YNiFx2VQgDr6CAbZ5N/rVw7ZstDsp6
	M1y8yIE9JOqULq38XFqe70cr9eOrB0V/NTenCOfI5dhiiZ+PwVlfPxV63TW2Ng==
To: Max Chou <max.chou@realtek.com>,
	Hilda Wu <hildawu@realtek.com>
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	dkl rozyccy <dkl.rozyccy@gmail.com>,
	liom <liomelfreenet@yahoo.de>,
	linux-bluetooth@vger.kernel.org
Subject: Re: RTL8761BU / TP-Link UB500 (2357:0604): persistent USB reset loop after warm reboot
Date: Wed,  9 Dec 2026 09:32:12 -0800
Message-ID: <20261209173212.228771-1-hex@freenixos.com>
In-Reply-To: <CABo4nEvLVN2W2hDaQJ20QjzpJf3AwsTVvra7=9wiZhG0fnbi3Q@mail.gmail.com>
References: <CABo4nEvLVN2W2hDaQJ20QjzpJf3AwsTVvra7=9wiZhG0fnbi3Q@mail.gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Max, Hilda,

I see the same wedge. Using a TP-Link UB500 (RTL8761BU, firmware
0xdfc6d922). Motherboard ASRock Rack X470D4U2, looks like it keeps USB
powered across reboots.

- The CPU looks hung: HCI class requests and GET_STATUS time out,
  GET_DESCRIPTOR works. Only power removal recovers it.
- 0xfc66 from a btusb .shutdown hook does not prevent it; netconsole
  shows it accepted 300 ms before reboot.
- 0xfc66, HCI reset, killed URBs, remote wakeup off and deauthorize at
  shutdown: 4 of 6 warm reboots clean, 0 of 6 without. BIOS legacy USB
  off did not help.
- Once it recovered by itself after ~64 s of btusb resets.
- While hung, vendor register reads (bRequest 0x05) answer ~1 in 5.
  Registers 0x00-0xff differ from a healthy controller only at 0x1c,
  0xc0 and 0xfc; no single bit flip I tried recovered it.

1. Is there a shutdown sequence that prevents this?
2. Is there a USB-level CPU reset btrtl could use when 0xfc61 times
   out at probe?

I can test patches.

Assisted by LLM.

Hex
