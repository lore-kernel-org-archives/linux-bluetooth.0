Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612270;
	b=W5MPGQLGzm/vfgJy8c5Ie8cdygZpHPZvWeFj3+x3QWRESajRVPNDgjLt/Hbire/DirbF
	 tBZo+0hLmXWrPiVfPM1EHqOnJ/kIueZ5CjUyzcQNBNW2dz2grA84OeLlU+xEPlajXxnuo
	 jKGqNLlg7EolhXWXhpJu3mk4i4wh0oK0UsauWQh1lDENtqCHyAiLn8cPgXB4vV5eXxast
	 USFhqY1jIS2g7NH5S3fm3tQfwgVwDG/6100ASEie4uVC68vyGxKBKF0Wo/sVbU1909mH9
	 tAlUCs+GkS2ZsWwgpgvfujfl1LvoGGf8BCXHP+B7ZC7XT1R+ItlisnVB7u08NBXJc/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CcMkp6ywYtxhcc3zNqFX/RApDwNmZTi0R+6iDAgq+Ww=;
	b=pbH5B6EShFzF+AQc5SjljZj/5g61vK0kf/LUfz6gDBxwCNbO3hvQkl4DVILBpRlpysC3
	 /eym05Hn6Pj3ZDxXOGQv53b2zUUlQ/gjJuL06U/7MZOC/Ns7BRJlo38xwlrRCmVPvEg+Q
	 8gXimLv7MdCmrRf/AzT4B5ZPrOFWfLexzUiMFE5TYdD/BYBFwQSBCzThMHwFIGsCKCcO9
	 ekQ6R7s/OjOyWGf4ddrCpa2yV3PPCcHgN07EOhHjMnq8IX7AbeOxtyx+ZPodyKLtyEAEm
	 RpYTRqIwAl864OHQjstEPhg2sQoTcIDVjTH8YSUIhF6nezlK+iVG+yqMsYDbjV+QwPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzDQt7Rn;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B44E606A684
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 16:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B44E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzDQt7Rn
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-980c4258105so1160504241.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 08:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612270; x=1798217070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CcMkp6ywYtxhcc3zNqFX/RApDwNmZTi0R+6iDAgq+Ww=;
        b=vzDQt7RncfPhWgCNiPo0J4ZYsbGaop/BzpvxXDwEMxAX/MmKdsNEx7PpSoeLYMQTIp
         O7vqVJpzv8vDkeL0oU+ByO64FFPtEZb2j3CXrW/dJlD+IQEwQmuM/VFRmF5q2a1gFkln
         CKdknXCZXFk9mqdxoSYME6XYQSU6ErcnvgqMFEY54E9NPoz1S1CxQ/C78lVOxgbeCmQV
         d7kRptW6F0RuErHf99FcgUTkzfRmeq8Xbj2Eof0Du0NAP6xZg9OsKco30Gmoqr0Lw6Ue
         Ov3Sv9JEUKb2B2IBw2ehIJnlnW36W3aA5MhPe/H/yLcEkiqyxYLuN6RrUCLLUYhhdbkh
         SAJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612270; x=1798217070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CcMkp6ywYtxhcc3zNqFX/RApDwNmZTi0R+6iDAgq+Ww=;
        b=j2bTAU5/pT2S9YGtFN9+O6JdpkPpsyAm4b6/elrvXGrD+dIeeS6lIrBGtJGM0WnxtV
         WR3/MGNCmLSe67CXg33wLmulpPf2HjZHbkovav18WLViI+w9jRfaHU6T6Uq0Y7VPZUxj
         1fW/u6JrFysedg/mPFE0BgkVtp6uxnFTzWH/eWP0+ABfsStoUQdRPyra8PF+pH3Wi2sK
         bU1NtRan/K0RvyVWbjjvqhoiA69nXflhdcVqb1c81oA6TgI/ERDEjOd/PJ7zXOINIPiS
         gGc12SzlB4qEbDl0lSdGqd3iDmbarM8gGB6z5aVxYSldFOdlot6uLlQMfyYcHE0AcJwd
         P1Mw==
X-Gm-Message-State: AB4q+uGPgprp9N4KT3gLAR5h8C9nf10Yorv+cXoArDwM605c94IK3/22
	vHYsEAb0sBaSkQCuhiFkkAuOUdluVWt3oit85D606oLkJV6IuCGPtIK6Bc1K+1203JU=
X-Gm-Gg: AZFdTZcCorKVWfu7WAduz+6PG4bq4gqgUJ92d16R3jpbZtIp1+S/OzFBsCxORvDUEOl
	lTqdB5p/my0ACx3rTL7CxBOxdOG76zhvMqmIAN3T92aoCT1LC+l/wT43fWU8K+4w1kLh720v4sp
	4azjfepm4cAr37f6+l/G5q9KV7yMrMFB3Eu8MyBTYWufYmGKjZRLdoWNFFbQMW/X8V/lsOQAdl5
	R1NvjeiTB0KYv1I51UsFGJZPKIcvN5nx/AejGcPg1Hhu1LVq+3jgWTo+bzX1fvEImoaHb4I2luw
	QgTyhFdm4mkYgADAZhCVNZkY+qJIqR5KnDENrSP0i0XMoCFoTLHiXEa6CRmwJCbeeuEA/i+ZNoD
	ETZnJ850dXKhSehqH1lU4fDVXooqsMomnjT7GMa40WabBUO/ruW2dWilwNpiW9cLB5d9jI5AQ0x
	iaQevHj0nkJcd0GnPTDM+Q082PcL9RDy0SgyhvylB2PY/sOIbVLRMcqx5qsWpLt+ZPxQaJGtprR
	IWDHm1IRlIhbmQXapgEcbtDFRNmDgblverGzVdGpTzi/KOIJ8Z+NoYD55R6aLYivo7yFjucOoyw
	+Rznc47hakTjW2Uu+QJFkKwBbUHRuJultbmSRLUkNXaBJELRiMdANdfcXs9JQWKnhly7f0b0TSm
	lsyU6V9Cbkn9uyXGoSQrWC6rqsjn3otzfImK2EF0mIpNJLCz8gvJ+y1Y42Nc7dkezgF68J44CSD
	gT
X-Received: by 2002:a05:6102:4495:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd6c3e4732mr3373508137.20.1797612269674;
        Fri, 18 Dec 2026 08:44:29 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd7b1be82csm950769137.1.2026.12.18.08.44.29
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:44:29 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 4/4] doc/test-functional: List the audio sharing tests
Date: Fri, 18 Dec 2026 11:44:16 -0500
Message-ID: <20261218164416.2030520-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218164416.2030520-1-luiz.dentz@gmail.com>
References: <20261218164416.2030520-1-luiz.dentz@gmail.com>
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

Index the two receiver combinations for switching to broadcast.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/test-functional.rst | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/test-functional.rst b/doc/test-functional.rst
index 6000b4ede57a..c970c22b4331 100644
--- a/doc/test-functional.rst
+++ b/doc/test-functional.rst
@@ -676,6 +676,8 @@ test_bap_broadcast_restart_two_sinks         Two sinks of the same BIS synchroni
 test_bap_broadcast_two_headbands             Two dual-BIS sinks
 test_bap_broadcast_headband_earbuds          Headband and earbud pair
 test_bap_broadcast_two_earbud_pairs          Two earbud pairs sharing a BIG
+test_bap_share_headband_earbuds              Switch earbuds and headband to BIS
+test_bap_share_two_earbud_pairs              Switch two earbud pairs to BIS
 test_bap_broadcast_earbuds_transport_created Two earbuds synchronize to one broadcast
 test_bap_broadcast_earbuds_transport_acquire The broadcast transports of two earbuds can be acquired
 test_bass_past_transport_acquire             Broadcast Assistant transfers the broadcast with PAST
-- 
2.56.1

