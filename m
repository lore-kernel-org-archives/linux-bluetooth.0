Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667296;
	b=i/llynOwzscegshzxc7rAtAKsoR+gWjKOwV+oNEAXfbu9vcvv7gQN47bUf+oG6GlULAr
	 gpeDaYN2iKfy0Y5hYDEIo5KZaBAtvuGbUR6/mLrkuV0sXmdQg5UKsGRMlXA4rZrsw6mXn
	 mgmESxNdlPZa664Fdy2pyLaWo4/NgJuzjheepomOoIIpOYrUQssU/naHi91s3DRCVbC34
	 Hz7TmoSSVbQu+AKuzxKKGwi43YfMw00/JWa7fgw8EYJm9t9Qe7fFzrpZGy/0/wuCkt75N
	 YIz3MdyAQpzFrjj/Wf1Ky5jcentwHyst9UqEYVsMHZ32lJjpbiYudBVTnEX/NPEi1/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=jH4W7qWXkPScYbDrc4XMtn7KCZVwWyrs3lOnj6vQtwY=;
	b=X/KfqjWWxnW1eAc+EQrpQpw9lim5RLs+zSO0L/runApqKS255g5lB2bUuqbEx4fCXVDu
	 117c8thykdGcNhqu/Jnq3WMXEPBR1+UciFJN9wpKcU12ymkljCEzNtb1VKWRGC7y0LQl4
	 KklbpdvgBIsFaTDJWhPzzb09N+1XWEZ5xbZ2MsLa5L+1XpFlqEO36S/sWTjpG4FgmYd1L
	 iPJ8LNH3FmniOPQA5HJpqV4vjBLQLKA7QlLZbl+RdYBTF385uCsG3loEQjhyrEwImiqBG
	 xCNm/Xa9E8ehIW2t5rchH4GN1ai8xYZgwdmeVRPYXhz+0JWIiK7o4rC3CNCvR+KfwBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoSfSwD7;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6672606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 08:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6672606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoSfSwD7
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1082275a12.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 00:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667295; x=1798272095; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jH4W7qWXkPScYbDrc4XMtn7KCZVwWyrs3lOnj6vQtwY=;
        b=FoSfSwD7HGrMilKEac3Bd0agnGZoyd55dpuLJObdOS2Iyc/J3vIBJrMCH5md9Yhfka
         Hxr853Led+xASlSZxdmTL9xDLiXafCy7FuALflXXE+cvDVMWVLV97HrwJ+aSNlW8x6Nf
         H4MVBseFso0bs3wE+Ao65hv8BIarIBR0W5KFJx8XZu48e5uPmweZJ+OEB1acpGM2u6OM
         bDLOF3utdsU4zNl52yyQSy+VZmtP5TSZJ8xCaoWK10aYH6GgRe6AhgB9BVJ0x7Sar0F0
         JBP0P4YeVYFUDEL4tTMyuZmZmsa4cySeAMyv6hTytMpsHtfFlcWBvt2tcnhU1rOzDiP0
         rV2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667295; x=1798272095;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jH4W7qWXkPScYbDrc4XMtn7KCZVwWyrs3lOnj6vQtwY=;
        b=vWztQOa8Yh/i41wfNczEeCZ5I7Lm+k7P80pSOaqyDYyT86lliNW6nOXDpBJKO8mnv7
         JtkSChg4R2u7HFV5A4Lqy0WBXG0fI1w//tDVxex9VR40NilX+m3iagMfKEIhShAA6h3s
         xFazAn+YORsfSW638ESpai7ZPLxVTsi7m0hogl9RjLKT72DUHQZ07AahBeKsCO6YHIJ9
         xFCTLMFpoCZhfIbZkMM2IWyOgaiejBbH575v5Xb0o3ZxRan2Uzy0GnraoNogup8p5+ks
         APYgmE1dKJrC9y+4VreE1j2TpV2f96I1pqOZmx3drACOYxNnwNT5muPx4FaoK4kihwth
         UwiA==
X-Gm-Message-State: AB4q+uE7Hn3ZV84hovvEwB1piwj1dHIl9NyIUq5B71H9sSdyCeP2iFhu
	5/T1/ZCtYpQlFFIFUII7zD3MtygQ6C5VVJfy3MFfwe68CLXmp0zGR+N3AhGR4w==
X-Gm-Gg: AZFdTZfvHzaqztdGJTiczjyFDEmaz9qq81fmVU4Ywdq0i9bBRO8dp313b4iwlaGwsB2
	bYMKYt9+1OY9ksjTOhvo2NVAyAEmwGQnfcLH+mf/ClI8vjWoWrb86DZMBc8DleypvxA9DAuQ82m
	qoUEQXER5aXJp33EkfnFzMUexjWRad9k8mgvDLUkLXCJkXBgMzVKdqnm41/bTEa5iRGs/5xA4UJ
	n3BQ3gu1Kp7tpJy5p4N3oRFTSvgR0pORlphv9AFDwY9EVr9SAjUeQt4xsmjc3L8Ny04segkQ0dF
	apXT3gnlk211JuAiV2zWJ2lV3dBwm10JxYZnRHzJibj8YHjvfWZPtVOK+BUgSsZQemddAKTGo3P
	bwDoI+t+HdGsR4xxx01b7zqv8I1GP802MreeMJGwjOx7HRhDvcY13XQHFleW4X+HueJ8JKEzKSt
	r/uVFZXCVOTdLC2TGUg8MeQcIIQKYA8lLyqRLw0+bwuNv9jo1BFe29AjSs90RfUxa9liVn5ES24
	bG4PdI+zUQiLYURGfz4lzW4HAOFZHSes1JPHjoU81Zca0vjRz6UySdt+Q2VDu2pw+51eE66tiOy
	hKxrB0ZbYNWxHaKXePcocK87tIhaG8ygUkkZLgPuQbu0BfyAtJGYuNMRNh83IQ==
X-Received: by 2002:a17:90b:3b8a:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b9b6965631mr816310a91.46.1797667295207;
        Sat, 19 Dec 2026 00:01:35 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-110.us-west-2.compute.amazonaws.com. [3.42.157.110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm710231b3a.44.2026.12.19.00.01.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:01:34 -0800 (PST)
Message-ID: <6b2639de.c2509344.1871e3.1d35@mx.google.com>
Date: Sat, 19 Dec 2026 00:01:34 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============9156242872294277962=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: Live LE interval requests and MT7922 PHY selection
In-Reply-To: <20261219060120.116861-2-cochcoder@proton.me>
References: <20261219060120.116861-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============9156242872294277962==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: include/net/bluetooth/hci.h:380
error: include/net/bluetooth/hci.h: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============9156242872294277962==--
