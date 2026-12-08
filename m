Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745772;
	b=Yzay/rZFGBVk8ee0ENsMBTnO3gS78+7rd6BbnLz3iSYDL4fGy3vkH3auxEYgcxXON4Rv
	 pTYop3YFYsSCLKIMZ0M2E1JfaXhzkaEWP86GoVSb0LL71sa4y68n7JljO5u1KpHssKKk1
	 vvHgbvv0zxMzZo+y+AmSsNoovrgHkvfnQrGTWeBfR29uWYxZHbcZWkZMvY4C3KzdFT127
	 h9n9iZMNTKq4wfCm/WqX6W3rA0y2Er/Q3LoCVQBnLPt9RGxNOPDLh2em9FerqLcOtbDEN
	 Odlsj+JIu9UqNPBQel5PCI/OtNnRcyToGbW+h+VLlNaiLGrafI0Dv7JjsahBy0g+puA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SdmfL/V9zf70fU+CX+VGJBY5HfKzXheFgUFGUWgmydU=;
	b=rog6baAKZ6St9XFMu0fz6XQdZCce9rrMTg43gP8bJ/WpcKdg6IuiuudU0CmVp5dhafxx
	 btdDr3jy86NoBsmG9Y2/sHDg9Uo6T5Zl49XRzZneDbiCkmyo2yDePhp1qjg6odSgil/Gr
	 +6sVaseZFrRyxLTgpPi2cKmhNBqh2AsAY6yaE4Mh6YIa+C1RqoHGTTphk5mM4bk/nlPib
	 5jVijcJ9qD1eqh0Aiuu9W9PbiQWXumqNskCvt7PixmGPtKOjh+KlOLQRPm8fa5wboESMg
	 eu9Q4hxzXCUAWoDG2uvftt4IotAh/iosxaf7q5QSMOJlMfxz0CWQ55a8fOEGJvWcSWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noXX67+8;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F1E606CFB4
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F1E606CFB4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noXX67+8
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso539413137.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745771; x=1797350571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SdmfL/V9zf70fU+CX+VGJBY5HfKzXheFgUFGUWgmydU=;
        b=noXX67+8EZVlLtT3weqQkaXoN1LQ0FjTDseiBa+YeVBn+zqP6OzbSFuEG8NjRse8D4
         7S+1HqhAXHTGzoZEDdMUBqqtqzmFIguffX9ixCjiPWZLx/fgMi/JU93kSt3GgSK1CN21
         pM41Pn7Bnbw3+on4Ug5g7Ef4VS3PRYiz1edDXqqyeXejvg2ZcfpimuWr4uA8807FiB4U
         byxO42VkBo13gVNY4NrouxTGAyACx6MCKnTDbQCmiiT40LTzqqpqgpegjsyqP+7Veyec
         cVD56AukuwbelR6RAlTimUj6jLZQ+Gla8f1++ByCi2a1Y8j3i5fOPWuX/UW218+ET3TC
         lIaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745771; x=1797350571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SdmfL/V9zf70fU+CX+VGJBY5HfKzXheFgUFGUWgmydU=;
        b=BDjKKCjiUM3w4EP1oBHOwnr+YS2WA88ww5XC3UoyPkGH++Z/nI+83PfUQ17atlkFKY
         FEiZRGscSfNvnepiBFHe7njuENhNMYdZEgyyw0urbDAgc8lzIJieZ0hOxNtbuj6Tma4E
         d/XbcqB3GoMswYAYigKyPz8cWeT8GD3oTj8Kss50U3tz/yiVSyebBLQ7oltdsqCnpNQR
         1Fat3jBs92dpiVQHzlVpVqCnNWBSvPiuD8jQKycE5B7ZMZYhAR2CQwlxj06425MVPo83
         IbY4tzDwuuw6YwYM7zBh3ODAorCpo/sh6sPzVNk12EdZj50zyxk7v5Zv1AZ+4F+8gwLk
         mnGg==
X-Gm-Message-State: AB4q+uGkOH0AWfU9uh6hqSMdkQwAZZ0S8iRDHGCfDAeoubCEHcy3Z9NP
	nSDVXCIqmugXNg+BvjeqNYZOHgACs1CFa0+u9xBVmMEm5oe1OWCRS8wdkl6WiT48
X-Gm-Gg: AZFdTZd/s4W8KB3zPbOZraEzXtQE7YJvGgdvoZAiA4U0VYaVVWsOXg4+iU8g9i3oULU
	uk3/xGiHKbao4fy5Ca5djl4eYu2vZAyG7YdT5h50KNC/h3ftmTfjlH0rJYT+CrNusBmIw+5pTkI
	1m7KjA01W8ow2ru8+iiFlhDhL/0yFSqB8jWGJyPGbX9cjy+QcFebZnfsc0mX3uangmxOVMe/IUC
	BfrLmVVTgAO6h3mLF2VDfFUtPy4BJnhqNcLxYTO+RC4eqIt8ahTQu/rgznKefFvdLvrHzXryxEb
	LNAlIEpCaelZRMeYIWrAnmmdpVFln1Rwfku+YyghlYTw1JyUY/IPG70kE9jxRrSgM3xsVAkjG3l
	5bzmwHElnN0wcGjFL4BXQVp9nPilpAleGSJcv704St9fRC+D2wcHYMBBTJF2a/G3P7eM+PuFjED
	d4bnE49S32O2uSKegk9GV5pXeAs3YF1PKpgsxJaI76zJ7BovWZhP1hjUp3Bnc9kEcNBN5xlfJJc
	KF9EBKOehW0Pj8VnxYOSYT2P3PWbNNZiNU6o9axcqV/xJJdCIYdDmCA97Y6XI/VKrvPP3jEHfUt
	PiV/IY1Yz8U18aZOn5ulanrrMiGmr00jUCqC9s6ptFNh2b5DeyR6msM+A8P2zfiHWDa67s6pC4V
	xAPBCVgWs6TJFHnvGzF47/vQsv1zmF9yZrZtGcL261uMHZuDESb6aNX0YQsf+H9IuS2uD4roauJ
	Gk
X-Received: by 2002:a05:6102:94d:b0:7c1:7ca9:94bf with SMTP id ada2fe7eead31-7daec80ca30mr14879132137.19.1796745770587;
        Tue, 08 Dec 2026 08:02:50 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae97bd767sm6685515137.10.2026.12.08.08.02.49
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:02:50 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 1/4] shared/bap: Keep CIS until Receiver Stop Ready as server
Date: Tue,  8 Dec 2026 11:02:37 -0500
Message-ID: <20261208160240.2562975-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208160240.2562975-1-luiz.dentz@gmail.com>
References: <20261208160240.2562975-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

As server, the Source ASE IO was detached on entering Disabling. When
both ASEs of a CIS are disabled, the Sink ASE has already detached on
QoS Configured, so this frees the IO and terminates the CIS before
Receiver Stop Ready, which BAP v1.0.2 (Sec. 5.6.5.1) does not permit.

A client may then see the CIS disconnect before the Disabling
notification of the Source ASE.

Detach only an IO not yet connected on Disabling, leaving an
established one to be detached once back to QoS Configured.

Fixes: b798cec4ca62 ("shared/bap: Add initial code for handling BAP")
Assisted-by: OpenCode:claude-opus-5.5
---
 src/shared/bap.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/src/shared/bap.c b/src/shared/bap.c
index f35a2b0a270c..d63160c2124f 100644
--- a/src/shared/bap.c
+++ b/src/shared/bap.c
@@ -1607,8 +1607,11 @@ static void bap_stream_state_changed(struct bt_bap_stream *stream)
 		bap_stream_update_io_links(stream);
 		break;
 	case BT_ASCS_ASE_STATE_DISABLING:
-		/* As client, we detach after Receiver Stop Ready */
-		if (!stream->client)
+		/* The CIS may be terminated only after Receiver Stop Ready
+		 * (BAP v1.0.2, 5.6.5.1), so an established IO is detached
+		 * when back to QOS. As client, also a connecting one is.
+		 */
+		if (!stream->client && stream->io && stream->io->connecting)
 			bap_stream_io_detach(stream);
 		break;
 	case BT_ASCS_ASE_STATE_QOS:
-- 
2.56.1

