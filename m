Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035467;
	b=vO33hAkjPgJ1UUToje22OqsKlSWo2XWrX9gSa7pVPbIPnDhRXiOl16aTgWTc1+iAdgMp
	 hWpdK/0eb20HLn9yryiX94uFEOsgBbf4NHNYhAB/bPd2lTVIm6QMpr+us919XBLF+9Pjh
	 ebfaP9HFm5xNNRf3mBu0fWjI6aZtoOvHrWKX1PPXlpINVrdgEVMEuboI2n7MViRXMHJ08
	 SElanqfxZuEpgxewj386o21zFSehTQ9TX3Z8+rECujGbzV12cf+aKq8aI6F5ARSLdnK0R
	 BXNhfl5iT2wbFOAfwzYCIz90TXSR62Gtou1hx2DT60V8GayxePuNRWuh9GbaJxaA/4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=4CKoAgJ7UX3CJCw9PszLJGCwsPJTnsg6fC1GwgSW4Hc=;
	b=oUeLNj3xNjUk0cX0WrPzBxzfpPa7GrtPD4NlnZ2wP6vMbht7k04+iNMnYd3abGY1s2mv
	 fjik1CUhZcOYHptrBasCczrhAhlk+JDVOY/i9nTi+O+SU0T+LzkL29L6rrLYF0yfNI+Me
	 TGrueqMappS33f/LGZQg6tONbWjf4SOk3qf5qTi2YniXllNd8m+UDxBIYtv1G9rs5k21N
	 XbVM+R7fyskjVT+GQzv9hN0T8y8YWsC+2KRMcHu99vK0LhJ/GFMQe5w4+MSnX2GTCzIyp
	 lp/CfpxuzCb2geiT2/irHHvaTdFeUHA9tnhJ8ZYSNvXTtT4e1n8fUie7ohYFVlLUZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRxMBajK;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8F8606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 10:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B8F8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRxMBajK
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-920fed989b2so97920256d6.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 02:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035466; x=1796640266; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4CKoAgJ7UX3CJCw9PszLJGCwsPJTnsg6fC1GwgSW4Hc=;
        b=SRxMBajKDQPub46yXj9GoQHjbbTWTewKz8owGHDuiekYIxgBHyp+z+wg00Jh4iMsce
         Mtw084Pa0nagzDcf2SvTo1A5O4d6rjV1FiGRLXVfg9L31jeprAkVzpxOppJG7YTnEQsv
         MoPQtWg+hCA9/TDwDxHonBxKBSB5NZdhriy6cLch9Bx3Rk63ZibUtYcKSbyRqKXuMmMj
         tKQ/zMkWng9MXuDqy611ghkWttZmgHswzj07E61AONffaKBojr053hpK+aQiizJcqldl
         TnNZmWnfsezTukNTcCh4sTZWevUL4RIbKyCiVfg3KG2P6j/AM589F7k9nYzxJK3d9zzF
         3JOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035466; x=1796640266;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4CKoAgJ7UX3CJCw9PszLJGCwsPJTnsg6fC1GwgSW4Hc=;
        b=Djqu8NLSPQleBuCdH529BjBZIjVHZDwzwUA/RMWmbJxYO69G7Qmbo20xG4O7hvoqOY
         WvqWtY4etC1gCAkJDbqtHpQpHAiaT4SGryguSsJxB2lsxUDgaZnWOVSAneZeJFokfjm+
         No6YJeJ7iAbqM4si3mZ96TVqvvSEaGbbVOqnQjoajYICqK6aWU4He5NbrI1R4bvtQ0ws
         fvgYubz6Scs5bEnKOQoGDYgsf8qcv+foH9GJruWWPP6uD3/11Oh4m3R+8v3BCr+2Rsxz
         rZPDxZCxkLVJCjOcQ/cZayxmu48dJL/xM8moeR3HvMitCA0yO9mH7/gh2lG2JyWtL/kt
         V5tg==
X-Gm-Message-State: APuU4Z/vrXo63xT8opAJ9RQgXDOF6R54mbntwI7CzBFbVN/uLsjdQV15
	UwOcTyZ+EbVtRVoifstSDbiDQ0j1pSNq3CEjG8Zhd/9cQ0MM2FatDJiBCZ/Svg==
X-Gm-Gg: AZFdTZeSP9bKfHHa6q/znqv5vqyxrUE2bPhiOr12k+gWr3szWd4NXu0aj7pwjNE37EL
	f1NZJZVDEXXwLcwk0sxNjybWAMnKMjk6fzdNGbOrzmlzgr9lHUmSiHM/KGH2nQ1yzt1I9cefXPe
	qdJ4LOb3pgwGYyHdTVKGsKWcjqOsXRyct8Rq2VSd7lcLbgj7pmladSNDhXq89rz65X4CEEIN/Dv
	xZq5fDSBXnBmlwEd6DoZpsIhtMuV/0PZhaVIPpcealKBJ0FZJzDBsAwQjD8WtJUQGuAOJ96cXjD
	XO/FcNnp6s8QNhyGkqe6zN9JhVJjigPqr7V/aMuKHzWGGKjNDAnZ4SaUaWz1zZQVeRu9JXDErHj
	O6PpvO/o9c0GARnzoOTAwCfJVIlvsR/wMbJJzOTYESwewEt1dWGxKFo1ojriLnssUtF0MfdKrKJ
	p7HOx/if3sT2Yc0EMJpVUsh0SMnkWIwkoAAa3MXK42TjSxaRoVJ9xbSrysN2y5rWFKXtXYR3BXI
	+sR49q7JWKxAj7bPxtDXDwdGPzdCGkNbeLhWgh6yILIApcZjdMKdSc9KVZiyhM=
X-Received: by 2002:a05:620a:19a3:b0:93f:1936:b1fc with SMTP id af79cd13be357-949bac818admr5799689585a.78.1796035466036;
        Mon, 30 Nov 2026 02:44:26 -0800 (PST)
Received: from [172.17.0.2] ([20.81.246.10])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm1488527585a.31.2026.11.30.02.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:44:25 -0800 (PST)
Message-ID: <6b0d5389.27a8fa0c.38cf87.953c@mx.google.com>
Date: Mon, 30 Nov 2026 02:44:25 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8577057614426025229=="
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
To: linux-bluetooth@vger.kernel.org, frederic.danis@collabora.com
Subject: RE: monitor: Add an OBEX protocol decoder to btmon
In-Reply-To: <20261130091052.383139-2-frederic.danis@collabora.com>
References: <20261130091052.383139-2-frederic.danis@collabora.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8577057614426025229==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1226528/

---Test result---

Test Summary:
CheckPatch                    PASS      4.62 seconds
GitLint                       PASS      1.97 seconds
BuildEll                      PASS      18.59 seconds
BluezMake                     PASS      280.46 seconds
MakeCheck                     PASS      13.97 seconds
MakeDistcheck                 PASS      141.43 seconds
CheckValgrind                 PASS      340.45 seconds
CheckSmatch                   WARNING   252.40 seconds
bluezmakeextell               PASS      92.52 seconds
TestFunctional                PASS      1122.78 seconds
IncrementalBuild              PASS      340.91 seconds
ScanBuild                     PASS      999.82 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
monitor/packet.c:2293:26: warning: Variable length array is used.monitor/packet.c: note: in included file:monitor/bt.h:4220:52: warning: array of flexible structuresmonitor/bt.h:4208:40: warning: array of flexible structuresmonitor/packet.c:2293:26: warning: Variable length array is used.monitor/packet.c: note: in included file:monitor/bt.h:4220:52: warning: array of flexible structuresmonitor/bt.h:4208:40: warning: array of flexible structures


https://github.com/bluez/bluez/pull/2948

---
Regards,
Linux Bluetooth


--===============8577057614426025229==--
