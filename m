Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269591;
	b=YoqQErN+bqTJ+bFQ5VFiFEWbfBhuC6Ma9N79zsWKBtBgvg32y6HKuklhxU4PUeet3HDP
	 CKww4B7CPoivbdCEZDX0J9rv1umSw4JWW0AEaHvp7u/0LDqwNgWmLazmY5BzztZLI1Zvz
	 PoDLHGUsr/o4IHNkp0cyExXbqKFjHZeV1JURxlygYWeu+7dPC0y6BVcbb9krXr38jOK8c
	 zHQ/K+yfT6/2nCE369Zw3itCm+dnrpODWp0i3LhUP14UEAcB3wdhHOxy+KVX9bmJioy0Z
	 PJt51BSr99oEKd7diY796yHnFQ0+o3XOPLqy8wS9whmUdBqX7dyQiY+jRCVTSvDB+AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
	b=zhT5UFVOAjHLkfSKrPOU0zb8A+7HNP3t7sREcdn6OOABPbjQAZMadhlEUBFv3yOnA+6p
	 wm6MzmbISnzlFOHnhhWJlcDLpimz6iru6KTUHSSvdZkqNvYRxhsGZRmyFsWhYqtl9VuOP
	 L0Y8LOGPf1TBGPBEq++EA+1lo3iO6kIPTcfiDsizgN+iFkXAFLdO3ct7wzJLqmNQYLD0U
	 JPYdQr+YcNp9b0nK/w9d/lVF+nJ1cdf10cufXJemiPzunMDsfnw/IgCKPTxMgQDqveKEp
	 sXBquag3/PCP7TFBjwUZMpoDRXfk/L8EOlXuq4nfss6nSvMPWfSEklj/Um5fuWOeR8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF2o1Pu9;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32862606A69F
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32862606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hF2o1Pu9
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db1ef651e3so2144112137.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269587; x=1797874387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
        b=hF2o1Pu9hO0GOXjsCc05fhtSlvnqdfyITJXQHCTUK3WdCvkJSZnAZaYjKyH+e4qdyq
         fDnnL4LGPfR9UJH3r7+zDNf2o2lZUVcDqS6lyf7ZcEmTUD2oG9q/aRjwx6c7elMmSaaR
         +WeoaErAfP1kD2uh99PrS2qS1K7bXze1cMKVXkHzGFoCcQQMGvskDxa56MdqJShH5237
         p48KVnHlUdpFxZbm+BZ0C+Skon+OtNGownsQiF0hdk4XB1xSzyLBXhRX2Ww8IMdjjWnw
         cQQc7dlKpFz6dlSYmBg7pV+DW6dJKG+gSYH03VNkcbWT7a5a0wgI+yti0G3Yeqpi5Gwz
         bGaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269587; x=1797874387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+mrbIUTCvd4omEdwTMUicgJgpaXDLdwKkxXBs1iMfnc=;
        b=Tz5ur1LZ6eifcup8oNcQK7JYl/gYQTw+a/HpUMxBPhJzMxG3nqdCfrF1tJ4w/PkOY6
         089NX+/oLNhcyn7DfocHJI+1RNKGEFMXcd/sXd9RunrNe66lWVuZCsAsrIbGaYFsasue
         hsOI+lprQSzczvhMULFuGL2+53aaVtMNXIAbR7IWNyzJ8Dlvo3rDc7aQDIZ9Xl8QlUru
         0APYcMJHuJakZsqBJ29VOwj1QWIQA6KOYzoaKnHPlUCv4UBjZHaEsJ9dbijB07suIcEA
         NpqoqyEGKY7osBe2c05vxxKurW91kK5zG76OwK7FDLl83GE414QTYDb+XlbXBrf5rdcq
         zJpw==
X-Gm-Message-State: AB4q+uGr9a3n3SyxVuJQ1w052Bdnb1dJKcL1NSwAc/ZBcs4ryDJvJ+bE
	b+1HWi5qHWcHSoSvE4BfqWA7XdksJbwur0Xepp0qtJtY2YgGea9L4Yrqlu/vY+OB
X-Gm-Gg: AZFdTZcnt+dySUQdJxwhFwW8d8Thidkt+OVzH/InxCacrmluz1rLVago4tzvovsiRAD
	u5HOHG8GZ71oL3pz2PsJvk67xeeN0Wzlt4BuITgmNv5ILVQ+0kFt0F5M2h0DCo115in301HGWVq
	D0DI3MT9QUOhlLnuIMwZR7B4Ny1XLz8W8h/pEC6mX9a1HF7F46mfGm00EFJPBYQQ0IVkf5DBmbd
	KZjTX8Ur0K4jYhrmp95LpevBsFYpW+u0TZTqfAarkhuUWbWJAq7pTcNK1SZx9J66BvF8lrKwx9S
	oELxuk7hku4x/VZqqJSlQSrJeLlR1WE4VkHy6QtGz0km7wjhyrPorOuaj2j/rWo2uAJzhjgnWS8
	1zs/O99AZuMFMK+9BVePTw/0g5ElC9Wd1rLCbGHU90qBOnajxAM+SegY3fbBFpkZNA+nAe47bOo
	jqfMX1cgHiITzbXe4Ii5d/ErsGLp0z+BX/QKHul5eXeivBAVO3QWIDVrbOja6LKz5YrP23+56SP
	tG82lENCm3naHFGsPRFtNMo3r9YvHE/SCjaIuTTqZBtY1TufFrO7SoNkg4GLc5Gae2kw5xEkHFh
	H6ZLbuOgW544eUrt/u5dcc3ddDwaEET+Rv216Hu1KgYLLMu9kKWORoo9hTb5uNXnGzSBzN6QqeO
	YW+7aH30hxnyvpslSLzlVsEJQUA1sctrGNIiRdxZNa5gj/7ETgHonGCk=
X-Received: by 2002:a05:6102:c13:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db8e17bc10mr4017641137.23.1797269587199;
        Mon, 14 Dec 2026 09:33:07 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.06
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:06 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 02/39] doc/functional-testing: Reference functional-gap
Date: Mon, 14 Dec 2026 12:32:17 -0500
Message-ID: <20261214173255.1070867-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

List functional-gap(7) along with the other profile documents.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-testing.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/functional-testing.rst b/doc/functional-testing.rst
index 371258261fa5..5ac8e982dfd4 100644
--- a/doc/functional-testing.rst
+++ b/doc/functional-testing.rst
@@ -16,6 +16,7 @@ are documented separately:
 - **functional-avrcp(7)**: `test/functional/test_avrcp.py`
 - **functional-bap(7)**: `test/functional/test_bap.py`
 - **functional-bearer(7)**: `test/functional/test_bearer.py`
+- **functional-gap(7)**: `test/functional/test_gap.py`
 - **functional-hog(7)**: `test/functional/test_hog.py`
 - **functional-mpris-proxy(7)**: `test/functional/test_mpris_proxy.py`
 - **functional-obex(7)**: `test/functional/test_obex.py`
-- 
2.56.1

