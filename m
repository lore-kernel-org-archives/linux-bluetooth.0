Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845597;
	b=lkuWcBqlvRlLacz2NZsbGXJtfxWZ9+/e9ufIod3DUjK113nnQlPHzYKGqO9wMsYBw4hD
	 yJcXbq70EH3D1+5ueVxf109ec3l+6F3LQEMn2dJCIhAHLVw97r9+ltHlzGX+2SjX4u/jX
	 Z+VvCBBP6F/zSGsH/EXPgnLijddyOTxz4vI9DWbGNDUrLUcRc99qv+tbCTWfkPwRCbcVY
	 qfGm0yFtnLwsdsMT9c6iHRcLtuK40ht2OmLLs1B3MKJUGP6qTTkbBu4U/azcy6UVS21WO
	 TfODll2vcFjmX8xpEBYJ7PtB6BPz0wzGYprUGLofdaJI9JTESRL758QJXosvxFNFbbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=VeAXwtUqHAFhj3pndF4cgkYtzdLUJ5iEXtP7l/vnnzI=;
	b=0/LFEKY12maFky0TSdeVk87meFiji0XxKQN4cDZK84Y0al8r9XbM7Bexkfn/JuUFacHX
	 gR+DEb8SuEsZtEDRlL5V8+8nYR0QT9YrBnLiHdOkm7YArk24P8FdtxKmA758Ay9Uyk7EX
	 ra2yte2CoDM7NzrJ1wumb+d9LB8uAx4sOvYJeRPJl2C/SAkuCMjS9fSFWX32YW6mKw0+q
	 zDuopptsKJTJ62CHcUOu0walhnXBwhyAShnKSeQy2UOPk/VPJQjdqjig4IsGephyMnpdP
	 SaXRpuXOGpwnK6z+GmCAFVecgHcH2NJoTuLJZQ9PGnWKjcLIXkHRO8TYqI7ZAMF6LFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJy4Rgwg;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8BA606A334
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 19:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C8BA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJy4Rgwg
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2efe591a1f6so5649345ad.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 11:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796845596; x=1797450396; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VeAXwtUqHAFhj3pndF4cgkYtzdLUJ5iEXtP7l/vnnzI=;
        b=UJy4Rgwg2UsHIryImI0kkMJBD7RjaLeT3qncQFYb1g6M+GjDhpP/wMPboC9xZlI5v8
         I9jeOxagW+Bc1pFQFsxHucKJTZGnHjO/UERWpuXU2fWGojbstmPUc5pNuHyO9nyvXCdI
         m/1iJUHVSXBrnTY00ncr9pFvzZhFxqwEi2K1ry9BXWI4lKSAcYQKuMJfhnwB6AFo/cZ/
         0V8Wecod/hnVm5QfQ57YEjnbL1qXPQV5ukKQjE8bWQcSu1xrOm1CpFYXShILLbGp7EaZ
         kRBV68Npc53SLo1YHqnKS34FztBxYCB45zVSTfWqzECQwWQ9r0G9m+SXGUkoFjBD69Mr
         DZAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796845596; x=1797450396;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VeAXwtUqHAFhj3pndF4cgkYtzdLUJ5iEXtP7l/vnnzI=;
        b=z5g1XfEP3IgnpoYyR1h7PnPquDXE9EBZsaOizVlriwVUDer7I3a0av4QnOLCjdn4qw
         WeXlOI+CVv0iiVyYZ8zrbFZw67cooQdglbkPd+gUJI1hP7PHKrKgERxOc9d7o1Wi6Se/
         YH/CcXkxzoz4CjGTpAKYaVr7HH1pl1iT3x7osdLn2bdIkcERbwndCVgFr1CBfHZQYLmx
         lIUDrbKRq/qCFx7XUDdd9femL/9X2ZssX9b47C6RDGg4trZGqIcSN1uuo+xTzJZGEC1O
         2e/uGdjbLAia7s4TYW9A0Hs2KZQ0un6eDV+UwnhJimkm5zvZQ+gK+FXbX857X3+DC0xh
         g+/g==
X-Gm-Message-State: AB4q+uFln+fnAIbfhzDQROQD2BmOgwZFnVmL9AMcXfoioypwxiQbI4B0
	EpWEYnGyBPHA5rIIDxcNQQh8FpeP39HuMAqUdWowpED+sOqLwde8bKFcx3QdPA==
X-Gm-Gg: AZFdTZe3cNXWUehiZ4bISiIztjTU6DhPL2RGOMaaCFxyMF+GwDwCWdpCeQtpdQVQZM9
	Z0OMz3UBUxESW8Siyj8T+Qlu/mtG3FCxkWog1gujR1ts1D9kHGPzVFpOO7S3utTfr2X4lkknxrc
	eJzyHcHy0h0hsi7/VDLaIz+GVyKh1nFA2tLU2tRBpv89NCUMI42Lo3MmNEUCRc8HDT+IpanUWks
	w6dIgQtpov1hhjuBfSefrTXRj6QZ4TZYiOj6tjRuGGUgRmcNwvQqSfH2RnbuzCJChCTz6pnCAAt
	HucxhQ+2GKNQvsKkEru9Qc8gxXCR0oU4X+NaBKnHabPla0QGDsyosyp2S04jpZO5pCRuWTSdGx0
	H8f/alWMwtdDLfaoaSIPSnX8P/9LaRwlbhWSAPt+Dt2mXNz9ZnL21NE82B9u0uj6PtrAHDOfSNW
	RdWkf5UtROSPwv7z9X0v121y1f1oGnEYGXAvxKecC5MkyBs0q2ZhdoFfRfWLxrV/1vQIwYJM7bX
	PZZ4aLqCU0Q1yyAX6K1y4nu5ZCsxTnaZ/DLrXzMClzFVDU0WR6xyE/RA3cYu20=
X-Received: by 2002:a17:903:3245:b0:2f0:3382:cf52 with SMTP id d9443c01a7336-2f42c55972dmr40410865ad.15.1796845595641;
        Wed, 09 Dec 2026 11:46:35 -0800 (PST)
Received: from [172.17.0.2] ([20.57.143.129])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331c72sm23477645ad.4.2026.12.09.11.46.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:46:35 -0800 (PST)
Message-ID: <6b19b01b.ac60b532.158a83.9387@mx.google.com>
Date: Wed, 09 Dec 2026 11:46:35 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8756220999084489543=="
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
To: linux-bluetooth@vger.kernel.org, akolesnik@astralinux.ru
Subject: RE: [BlueZ,v2] gobex: Fix utf16 leak in g_obex_header_encode
In-Reply-To: <20261209105900.203365-1-akolesnik@astralinux.ru>
References: <20261209105900.203365-1-akolesnik@astralinux.ru>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8756220999084489543==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1236851/

---Test result---

Test Summary:
CheckPatch                    PASS      0.52 seconds
GitLint                       PASS      0.36 seconds
BuildEll                      PASS      16.24 seconds
BluezMake                     PASS      236.00 seconds
MakeCheck                     PASS      13.86 seconds
MakeDistcheck                 PASS      122.34 seconds
CheckValgrind                 PASS      292.79 seconds
CheckSmatch                   PASS      240.77 seconds
bluezmakeextell               PASS      77.92 seconds
TestFunctional                PASS      1052.41 seconds
IncrementalBuild              FAIL      254.07 seconds
ScanBuild                     PASS      867.56 seconds

Details
##############################
Test: IncrementalBuild - FAIL
Desc: Incremental build with the patches in the series
Output:

error: patch failed: unit/test-gobex-header.c:27
error: unit/test-gobex-header.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"


https://github.com/bluez/bluez/pull/3009

---
Regards,
Linux Bluetooth


--===============8756220999084489543==--
