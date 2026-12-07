Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628996;
	b=ur7HZi9Bk01V3oxRYUqJHy0Dd+okZ/yj5eJ2T36I99ILK7DEQYIgra98k/8TADWjRyu4
	 OzBJkFdRWVx4pJTE5LmZwejYoYOnLdf0gWI4gBTSGkaJvIk7vQHLpLWbYtkGybMe7pgeF
	 VL2PPIHbqZj8xWe4PZddMfFE0RF9jFuPo6Xhd79m0a8+JdfK/rWLJPiZqcbjvMIHtMnp/
	 SVJKmPRnEnMArEtmI5Gb5or7insg/2I2NTCkpvxxlWUzKsoEEWoTAKwTVsftJbLf/rWCE
	 V05xmCxJMSpT3ugvOKvgZHUOIZIv8v11zvPwHfQw9ZiC8An41PrxgV0oXUi0v7oJS9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628996;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=9KptS/kt3n5JI4UbZ3jG4m+RtSqTHgoxj9q3GbVOf0o=;
	b=x51zaPQa5AwSl7Hwv62WXbddm1NAGcuFinpHZPL/7qcw8HwaJbhR5JI/wIfU44Wd/acm
	 zuRa6V6PuG6PmImp3y67WFt5nZtdp5Zbep6xQgs5SWG1KGFgPw86hM6sX2DiFWjs1YLl5
	 LLwOKZEyghFc2zC/pQHC7zVYWvBgPo+6Ix+ANh2ISyTN+lYe2b8oW3WwO+wKkCtBKMk06
	 DIWePLKxHMLQRFMl+OV1dDomzlpQtjg3ckl63cWkjyskAG3HJBmzyJDaW5KhJqSx52kgR
	 CDJ2zIqfnHAfO4xMzFpOdcQfE5aTQMcbmwEYFQgxdC5fUGik82GS7fk3Y9AX+6nneew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sadiqpk.org;
	spf=pass smtp.mailfrom=sadiqpk.org;
	dkim=pass header.d=sadiqpk.org header.i=@sadiqpk.org header.a=rsa-sha256 header.s=MBO0001 header.b=xVga8EQd;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241B5606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 07:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sadiqpk.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sadiqpk.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sadiqpk.org header.i=@sadiqpk.org header.a=rsa-sha256 header.s=MBO0001 header.b=xVga8EQd
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jjYnZ0VKKzMll8;
	Mon, 07 Dec 2026 08:36:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sadiqpk.org; s=MBO0001;
	t=1796628994;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9KptS/kt3n5JI4UbZ3jG4m+RtSqTHgoxj9q3GbVOf0o=;
	b=xVga8EQdc0qJAOUhrto3/NpZPyGQ+60U47LKsWD2vBHDKapLUU9aaj5/WETFUH2Ngixjsi
	kh/KahNDLYGxe6h4R+3+EgZngJq2v/TxHycm711hS5y1hT8sQP07m3IjNT7mjwQuQ/CP5W
	cCOhiNah9JsiAdfOvBsz6svRvSAXsIrFCG0wN5AmWTZ6P+Xow7H0F8m49KGH65zah743WQ
	Nl/51ht1AQYgdtelHEyO3sDO5NyotJA3rTTosmt+n6lXPx0j+I0REwW3FK7ndTDfa/7e+r
	VMxqENFjF87oFXmslA8au7SBGKnekQaKx2PAjbPnOd1r3BUTy54/o2webbVN+A==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of sadiq@sadiqpk.org designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=sadiq@sadiqpk.org
From: Mohammed Sadiq <sadiq@sadiqpk.org>
To: linux-bluetooth@vger.kernel.org
Cc: Mohammed Sadiq <sadiq@sadiqpk.org>
Subject: [PATCH BlueZ 1/2] obexd/map: Ignore unknown "Types" filter values
Date: Mon,  7 Dec 2026 13:05:40 +0530
Message-ID: <20261207073541.602504-2-sadiq@sadiqpk.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207073541.602504-1-sadiq@sadiqpk.org>
References: <20261207073541.602504-1-sadiq@sadiqpk.org>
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
X-Rspamd-Queue-Id: 4jjYnZ0VKKzMll8

Newer MAP standard has introduced "IM" filter.  There can be more types
in the future.  Instead of droping the filter, ignore unknown values in
"Types" so that clients written for future standards won't break with
older bluez versions.
---
 obexd/client/map.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/obexd/client/map.c b/obexd/client/map.c
index e9dc198e2..1c9d7f719 100644
--- a/obexd/client/map.c
+++ b/obexd/client/map.c
@@ -1534,8 +1534,6 @@ static GObexApparam *parse_filter_type(GObexApparam *apparam,
 			types |= 0x04; /* email */
 		else if (!g_ascii_strcasecmp(string, "mms"))
 			types |= 0x08; /* mms */
-		else
-			return NULL;
 
 		dbus_message_iter_next(&array);
 	}
-- 
2.47.3

