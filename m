Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656793;
	b=k6TTXw6T1VfyuIcpXHlbrktmzTLS6N2l9TPyy35I6/+6IV9ta0Q8rTzZ00+zyyCdZqqu
	 WOXKxp8wQzSnlluKPtJ30q9ufML1hREumG4xYsIVDzFB+PFsIBhABODiARooTmnj2jofS
	 t4j3uiFWo6LpewZS21VmTYOVF/FBmWYiKhPWQgL+tmXZ9TPzLJVgtrF85Yhgy8NXvoLIk
	 dz+3lGxjANtsCuWWNad2ycgPoyl3qHKVxm8CNXP6jQ+0Kb445hgyHr8cYpgIkQQUMnBB5
	 0YhP+yfbzF7CsfKszVESZkM1alQ94z2+gBdtZjfl+i9RZlouzVYxxoTzLByyiFabz0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=1Y7a3gIJhPQZPYIqnYpagOFLRIYUWPX44Ex9E3d5GHA=;
	b=PKJMTbAEV2jPVSkDgsAdqx9S/zzj0LeOxRSzNKWZ2gtv6uLZxNzmZ+XnbuZRsOTKtTtn
	 QVvusoVmvE8TGqoT4DjF3IVadKIcfE2I+A4tOe/V3MURwXksmJ6uQ39fMS0DukZ/JugOP
	 lNEsvX3DM/YMvKuE7ZQyIlMAUMwmy3okzKTXVMS+r7AxKDrVbewMn9ZPCXWNrabSn7LVJ
	 MQXEyVNh0uTWTEUQtAIyC2mA6zD7KXpYGUQL4QeTtQ31wj20mk9KsFiqcgdNy+yf6WMgn
	 l7JSSplU1ttfhcVHTnJTuO62/ShRWWxGojlWNS2z2BXq0cycRd9qXIG3Zf6/4O4R5cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9rTUSil;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60443606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 18:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60443606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9rTUSil
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so3458786a91.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 10:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656793; x=1799261593; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Y7a3gIJhPQZPYIqnYpagOFLRIYUWPX44Ex9E3d5GHA=;
        b=y9rTUSilVlpdgr6Q5r+pq2EQLkUPZgxo5VI4+mC6VvIhp6l/J38M0PAEu+w2fkvsfn
         t/rUiRqiLotBcebLvyq861nz8mA2OyFNHnoHQue3imTxHeC1B+BA+iRWvYJDGee5bvnb
         i6MyXdgM1lNUFAWYsYXcBkMkIwEsy0mCF0m7w1XbzpHTDy+z3/xDuXSyev5cpE16/cZK
         S4rXa13/f7CvOTLo0L4TRnW3rVIMlsKaUQn7sbwIr8v0f4rPf3VKlS2yAAfBd2gXob8i
         GbCIqYBK7BwGqh/g1c1MiOpTkF9gIc+l/1FeIhTgcSYZXtrGRQEdQTbyFH1exgZpFpND
         +wgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656793; x=1799261593;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Y7a3gIJhPQZPYIqnYpagOFLRIYUWPX44Ex9E3d5GHA=;
        b=oc4bvxd7fe70JvUW/1UQe/c3e9QkWpavC9+WuxWH1gxbEsflEIBKC57VjL04Wwzq71
         EaRatbc8Pb+GxkMliQ1t2NevCYPhq1pK+SG54/0MSkyq1xPNEaeRQ4Zf5TdXfBvpNn4j
         12XtVka/ksfHiaUChoQVQ1HJQJsxM21iU/iHr9l/yhJgkxMJNLI1i9pueuayz/jcsRbj
         e86UFPcQZ3igI5OmlTs94SMguuvoMMUsFCjAVar61tlGSiMu28hA8bUi4g9wLn4xvK1e
         n/DWC5OxhAIaBElULBFbwQ/2PxdF6oQCjovSUJu0L1Pnha8+APP3SXtAYfH5ZcGHtLc5
         uCYQ==
X-Gm-Message-State: AB4q+uEwxARYf1Ke1ewqD1mn1E0/M+vQXmrS+VKBz5VnzC2E/eHdfX8i
	Ss56UN9DAVenkxGGBIYY2RtAIgh2MzZbsFsJryU98PFhC0Z5wqB9HtBR/HawoQ==
X-Gm-Gg: AZFdTZdEHKmW1HxnYhNsFefddJek2iKGSQIwCGO3VTTrT8EFZNEC0fG68Qc6yitCYbu
	dx6Dsq8p2ej9cwt/Zv0cdMUtFrQQmT3DwVZW++Lt2fsQKqzYH91Es5ONP00ls0RaLS7VpXR+DGx
	bjRvBVGcfCcnhUxmVEhXKcU919SWcQHgn6Wh3fSr9xaBo0tL8WirI6SLbbrRa2m+ib3/Dt52nuO
	6LozOm0QkRCsxA5DoyC40rSmi52/9VYNGYtD5rxPGpvJ7WN9rgUR9cG4AWB7WTmrkfMW4jE7Z/Z
	kYd+A4YC4JzflJAu4STsIzRRUrL8vn1ejR4IRZ2bZhg1mBn/HWXN4P1nuj+yVuNnO3lHzqp3fia
	Jzsm/EsaEBtymUE6lepoBnNwd8iu3cT4sLPtbeVdE6qD3SbGeYJeg1HJ27NCKc6zDIsyKJA4hIb
	1Bz69foLFXWFDiQkTX15caUfam19Ndv5xXHkCLqs0ysMxQaX2MACyezCM2QuVrXBBawSQt74uVi
	SeaJ3xOr3VvEgd7oTVoAbXpOx2L4uU1oLok7+N9FQVRvtsAHg87bMLHY7qKfJTKyrGpxel7/xk2
	7SktxDv31x+eH5q4jV06dxhYXCHSrw==
X-Received: by 2002:a17:90b:5590:b0:3b9:babe:67ed with SMTP id 98e67ed59e1d1-3bbbb7dea75mr20625832a91.44.1798656792552;
        Wed, 30 Dec 2026 10:53:12 -0800 (PST)
Received: from [172.17.0.2] ([4.155.101.205])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm38525961a91.6.2026.12.30.10.53.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:53:12 -0800 (PST)
Message-ID: <6b355318.872bdaf8.3cfa6d.9651@mx.google.com>
Date: Wed, 30 Dec 2026 10:53:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2086453078610104475=="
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
To: linux-bluetooth@vger.kernel.org, aluvala.sai.teja@intel.com
Subject: RE: Bluetooth: btintel: Add FSEQ support to the Intel BT driver
In-Reply-To: <d2f92934be391de83e3898a45f6a7f1f34870aca.1798594846.git.aluvala.sai.teja@intel.com>
References: <d2f92934be391de83e3898a45f6a7f1f34870aca.1798594846.git.aluvala.sai.teja@intel.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2086453078610104475==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257077/

---Test result---

Test Summary:
CheckPatch                    PASS      5.52 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      1.74 seconds
SubjectPrefix                 PASS      0.42 seconds
BuildKernel                   PASS      34.58 seconds
CheckAllWarning               PASS      39.04 seconds
CheckSparse                   PASS      42.03 seconds
BuildKernel32                 PASS      34.60 seconds
CheckKernelLLVM               PASS      36.55 seconds
TestRunnerSetup               PASS      814.09 seconds
IncrementalBuild              PASS      50.26 seconds



https://github.com/bluez/bluetooth-next/pull/1477

---
Regards,
Linux Bluetooth


--===============2086453078610104475==--
