Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937122;
	b=kbvWbdROeKP0XHKgilXTaeLQnjzrxr8Bxvu9O/+QlqgHseEP1D4UGfOxB38JkLg6+Qzn
	 kUO7D3/qG2Hbjel4uLuzY8Gb5x1TS9bo1IVkvpedAtWz/8BHkLKikXjwDxYdZJgG+hf2I
	 U7lhc+BPTdSxGMHTi2jfWk4FXcmOe8nJkYS6Hui7lN/900VUU9/hMTVjJ84hBXpPoJaeq
	 r3F9gk6aQaay20iyT318mCIeGKjRlqbA7GH9K0pinggGx1Lh/B68JxaH/k45145tsT7jk
	 4OzA1o2wfeKyQjqz5WFypErCWcDMt/nIUTKInT7SoqWe3r05FaxQ69ik4BjBPo9iEGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
	b=1uvDBTx4RlL+ttxsJvqG70ZV5eifLOhiC+CVvHocPi9HwZL/N6N7b9GhuU8MRDbp7kU6
	 qMz0PBk5X2LiVPzDeHZL5hk0qXFbu5SYP9eKLBH38LVTXyEeHfOPoQlJXR3S1h67hz9Ch
	 YqOb6nFSYu+1SKZCd4V9Mg/LRyAr6C96FjKjzQbNiIwaSbGr/X6oOI/NzXVIgnJqKMHfQ
	 SUOAfi9389WKC4dct/H8U7hdorZZFM79JmCHyATGggMv2ddrMiMB1YSebqm/JFAQBtTaA
	 vjZyH5knBHsH2ojS43Acfhm8O8leWijhxTrzvmCGORyjIcPGKCTc2/FzqFoKbp/Z8+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrMW7mvy;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6585606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6585606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrMW7mvy
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0207f83a3so940366e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937120; x=1797541920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
        b=rrMW7mvyZPBq6QucEp8D142RwQ4CtHw1Gde6cZ+krMkzEYCsUi6OdVRrwe6jf3kR9g
         v8FADuogBgzeSqbuiKl21WMK/oNVPC3/A8fNAJiQ1aC4A/oADi1wbMlK1oJxCBVihogu
         peeYT6XPx6w/fBHTdafh0ImYrmT6QDotpZ0OZWJPJ9my9gB5XoBPi7W2xM4dCsk2KD16
         sulGco3TwO3HnikFDFkgVywtgeeL9egRcJSwYoJTDNW2eANpfyjJe+vpDqaKi8OdKYWR
         76yafVCupatMpbAO374XJQDKHg8eegqFAcKjZjtYHJkjR5EEtr+eCwANpVP9YiVzVrX/
         pAGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937120; x=1797541920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=391STNIeDkuX4TdiUCTrUt3106ALe+fJKkZL/WGkc9k=;
        b=bk68N2HuH/+P25iCdVQn0FHjtOmdwjRTvSLv51NIj2AyiXrr0kdk/0a+gN1dBr92HA
         nSU5zv468ZRW1d+qKCejidvahn5zqOK2rHnnYmQGMXm4MrDTSat/OXDCgZgr+yga0VvF
         sbx09YUIEKuoJM3nNbMzc/5+S/Wro1GKB1A5LN3wBTPHxdzX+SUNERYdUCm2UDXaNzP6
         IEGb+SKOoLSylerO5clyryk05vcqu6V6XrIjxoe6BOVezJLH7QJ+xIDalVePgFvU2amP
         Jd8WFXUOnbWofm6ru3qoCr6c6jO3sAjm4Bnz4inU6t22tP8zC6BvgOiw5f+VMgXnCcvu
         L58A==
X-Gm-Message-State: AB4q+uEJqWT0SkF98NUv7AcBiMjwJP4uV6SObSYNPRvMliM9FmTNyMoe
	sPjNak9ukP7TRSgHOWj8oawbQTv2myVo6No+aejPpbxU7hoPG51wY4Pj9q0TuZYJ
X-Gm-Gg: AZFdTZd6bml0W8Gy2nCWKs7UM2ctPzVSmGRG5DgbQ0n9hr3t453/L84Ueo7zcr8wVJk
	iMjBj6xX59ukxq2StsQw7IPb4Qus7i8kpuaEaGmydA7SIR4zx/2EDAJtb+d38r3u2TqdcXgNAz7
	zIMw/eN72dL5eGav3236SsP73dCExcEEgsTx1/sWdw9FU3svCKBSI9EdYWPLqrA4b2KqISrK08Z
	cL20J5R4ShNb/Mzi5zdF9pU1sbXGKejkAmYaQz0s4mIev2Vydvr7L5LLheNo0GLm7ceRz2lzNqq
	kwvQ3WRVS0xqRTSNIQ1CqPXfyFOS1wJnqg9YFEvgUuLj/5dflNiV+iMtNpKPUcZjnW9rnP3LmW3
	Ug6KPlrU2IXvoZSfo6eDFNuAQtYszS5wtYh4i41agFLiMrb5QuoTACrfTBy58kinsGMmSvGI8+d
	tBlt3tg0Z3WIHmyCvAfWNUYGk1qV/+lA9VAQ/Jre5A//ppjo+Cpr0OyDnqBAWQx3Z6Uez3GE4oC
	EP1+DbJb5anUW7G+NjCLioUqETBSbOhe0LcMf5nsQwJvZhHVhu1NIJy/faqtBBGykGIxswtrWAd
	Ue7+HzYRf/0WgmJ7tCmjo8NhVUNy1wFuuXbpXQ76skb7frtm8L6EwPfJsrosZ70VKn4vBgceS5X
	XF2KJzOElZxjLc0gUEx90sy+Ly/0+qIKOGxUGxKkHm1xkSx5LQ/6UZDw=
X-Received: by 2002:a05:6122:32c3:b0:5ea:f169:946f with SMTP id 71dfb90a1353d-5f067fd87e0mr244218e0c.8.1796937120559;
        Thu, 10 Dec 2026 13:12:00 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.11.59
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:00 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 03/39] doc/functional-obex: Document Object Push test cases
Date: Thu, 10 Dec 2026 16:11:11 -0500
Message-ID: <20261210211148.3821870-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

Describe sending and receiving a file with OPP, so both the client and
the server side are covered on each host.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-obex.rst | 68 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/doc/functional-obex.rst b/doc/functional-obex.rst
index 6cca30978b42..349c84cdcc72 100644
--- a/doc/functional-obex.rst
+++ b/doc/functional-obex.rst
@@ -88,3 +88,71 @@ test_obexctl_list
 :Expected:
 	1. ``Connection successful``.
 	2. ``ls`` prints ``Type: file``, ``Name: test`` and ``Size: 4``.
+
+OBJECT PUSH
+===========
+
+Two hosts paired over BR/EDR, both running `obexd`, one sending a file
+to the other with the Object Push Profile (OPP):
+
+.. code-block::
+
+	+------------------------+                 +------------------------+
+	| host0                  |     BR/EDR      | host1                  |
+	| OPP client             | --------------> | OPP server             |
+	| bluetoothd, obexd      |                 | bluetoothd,            |
+	| bluetoothctl -a auto   |                 | obexd --auto-accept    |
+	| obexctl                |    OBEX OPP     | bluetoothctl -a auto   |
+	|                        | ==============> | files in /run/obex     |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> files are transferred towards
+
+The hosts are paired with `bluetoothctl`, as in test_gap_pair_remove,
+see **functional-gap(7)**, whose ``auto`` agent also authorizes the OPP
+service on the server. The server runs `obexd` with ``--auto-accept``,
+so the objects pushed to it are stored in ``/run/obex`` without an OBEX
+agent.
+
+The client is driven through **obexctl(1)**, which can be reproduced
+manually with:
+
+.. code-block::
+
+	host1$ obexd --auto-accept --root=/run/obex
+	host0$ obexctl
+	[obex]# connect <host1 bdaddr> 00001105-0000-1000-8000-00805f9b34fb
+	[obex]# send <file>
+
+test_obexctl_opp_send
+---------------------
+
+:Setup: As above.
+
+:Steps:
+	1. Write a file of 1 MiB of random data on host0.
+	2. host0: ``connect <host1 bdaddr>
+	   00001105-0000-1000-8000-00805f9b34fb``.
+	3. host0: ``send <file>``.
+
+:Expected:
+	1. ``Connection successful``.
+	2. ``Attempting to send <file>``, then
+	   ``Transfer <path> Status: complete``.
+	3. The file stored in ``/run/obex`` on host1 has the same length
+	   and SHA-256 digest as the one sent.
+
+test_obexctl_opp_receive
+------------------------
+
+:Setup: As above, with the roles swapped: host1 is the OPP client,
+	running obexctl, and host0 the server, running `obexd` with
+	``--auto-accept``.
+
+:Steps: As for test_obexctl_opp_send, from host1 to host0.
+
+:Expected: As for test_obexctl_opp_send, with the file stored on host0.
+
+:Notes: Covers the same transfer in the opposite direction, so that both
+	the client and the server side of OPP are exercised on the host
+	initiating the pairing and on the one accepting it.
-- 
2.56.1

