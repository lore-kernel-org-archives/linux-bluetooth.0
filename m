Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889503;
	b=bQHApQEuI5hgkkLd5dESAnyeG9thlg1bY1+Wzy6xW2a/Hxz9g4ScDDjO5+nP+S58g9IS
	 s+Zf60FwLkIBCXGXmOfhSgW+Nxxjgm3KjVWTIoktluB6TbDAKiVe7MJDC/PapIwmZFQNk
	 xNvbxTAfGfLBZ79sgKcZmc2U1i1uqmPpYbYavgW/n/VGbKIQNPPscTNfOqcup6wAs8kA4
	 nUX/oQju/4KCh8RWAsLd3kWxABCjSGwQeJxJ3QZxSY+8X0FunouaD3WALuZWsYnAOiSYC
	 cazGU6s2jh2pjtNIMKiEtdKC6rwxFelxIVZ0u46qjafy9JlddhpiD7tpiGPLLUhkLwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=rF+nsy/1CeVkjdM2WetWCXzbqsWIS6BaUlIYzkT+2D4=;
	b=hCcRJP/1/89lggoe9tNnmlGrWf14IDBVpg6RPpxke/4wsu/EYl67gJkrcXvuaniMMEPR
	 U1b5Y21wdZTwW0Em3ZlHK0Y46O8ziegrIdMkG4PzDRiLI+kOP91zIS+8Uq4pU68PKHvvJ
	 NJ6e0lm2BFf1ljW+7lJzW8EOCM+KKsmjH0hAjXFJDj6agUXUFuBa+Nf2loIWNVr87ZM5v
	 8Yv4EFyeueNpQLr3ju6L31HdqZmGoXfakKv9D7HkoQESulbbw5FEBocumiWvCS8MFxDNY
	 pI9KHnThd6ddL7QgryDDcOrliPJHE9QhDUbMHaiY6NynqtbZpr6b+0MBaC++fpfjV7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjvFjW2q;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8F0606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 07:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjvFjW2q
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f037bc348dso15480475ad.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 23:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889502; x=1797494302; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rF+nsy/1CeVkjdM2WetWCXzbqsWIS6BaUlIYzkT+2D4=;
        b=TjvFjW2qd7D3lSWA4i5JVI3dDURdRLUuMc0MbO0d5sOJRpcM4pQ7UiHgGyIsPpcpVW
         yV9XLHcGdAVNxXV1alYj38BbJkN8wIOFuxS6C7zNrqdxNqi0NlKN9NcV/bERyq0QWLzP
         i8bu1762M8eGm886nv/yHCTY5l2QdmjCo/3ZjHh5mdX4bZIM2aHrMCfiddtvYZo0tDXS
         58vnyxoF2aroBe5a07BMiv+KQ36LMIveVbIUK4xfku0uTkC4Cc5JCH/yYdA/OiRFCeBz
         qTa3BsiiKGU2LxESOGX5Eqwltig3/DB2OaHEwoplqZyISPRQSMkN6nHgMWUQ2xhvyo1G
         mPaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889502; x=1797494302;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rF+nsy/1CeVkjdM2WetWCXzbqsWIS6BaUlIYzkT+2D4=;
        b=kgw5VbQHKvhZTacUmEG6e9a/KDFQNm+Ytq8xMXP6+G+l1wQbCTEU5N2gBHZer/NEvG
         b1jlm3ZJHb4qLthssFRgei+VeKQoZnjVmWU2ctq6p++ZKZ6zZP5XcwR34QF0AFLD08+D
         DaarKcIwBZmJONALFyK0mE/34Gw5dsHFtjSYEtmbvpz1DZwMS/Tm4+wyVi/fU7stSHOm
         ROfsbkPFJH6mXjsnIJclP2fAVzGTj+DsU90gwjXKE1abutiOEYLUk7/ZBwVeTVDF3qoP
         PFxxUY7csdYHy2Bci6FjtmcaVtYM5XuWot4qOV+jEHGo/Az6S00Qf6akQ5RISv5PPJ77
         3fHQ==
X-Gm-Message-State: AB4q+uEwHuI7jwRoCVaF/hSrpa4+MIbj1yzdgXGmWDQ0wUpIhyTRF6AD
	j5ZyK/UoO7PqlCwlo98DWhyaAFaTGD00B8tAZqWpTKIwb+qty24qUo/UWxKaXA==
X-Gm-Gg: AZFdTZefV4YEo81yKwRvM2s7SBatt77ktOEHfopyEHP+9tGH2OpBWKoC6jaHQlvsU0Y
	4rmW+UnVkTfbK5e7pLQsyqk9Q7IpbF6G2nguBVTMQ5S3m3EOKAFEa9EGT4PiUitaIIBeMOqygOR
	GfXkwU0t8LuLErTJVpu4ATkWaR6j5Fl+rvOvRHb5oy4RVpmm7rv1dinYyX29JNZFFWQ+Wn1DtM5
	+8KzJHmifOHss62FqqbiHgM72ipYRqIX14ZR8hW7rGdvSWt0S+hvLgy0jM9qVixiA1xy1YbA0S+
	l1meiOPBYIzD0y5U74gsq/i2ycx6MwDUq5q4TsEJLdVofMxoEItYBOpiP5Yje+YMDmTPUcc3nHQ
	+veyWdvZv5mzPBHDEAoNvuNkOqPFZXMBCFsf7aDcroOslW8huR0IkIukVbvOMpvDOgEajs4NFgR
	+1CIstS8+RRjr6qJh3JqY/cFVvcGW4DtkY9N0XK7eqORZP2x2o3al7EkqyloaskX8e0h6yjB6FW
	82WedjoSZNBEsVZglEKV4BV64XVv3UHEYpD42tC1ljqvarH7IOjnnBRcfeLKRe0
X-Received: by 2002:a17:902:d2c1:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f42c58344dmr53306005ad.55.1796889502104;
        Wed, 09 Dec 2026 23:58:22 -0800 (PST)
Received: from [172.17.0.2] ([20.109.162.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c40cf91sm34400615ad.70.2026.12.09.23.58.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:58:21 -0800 (PST)
Message-ID: <6b1a5b9d.d7603c25.351331.019c@mx.google.com>
Date: Wed, 09 Dec 2026 23:58:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5033188016429185843=="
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
Subject: RE: [RFC,BlueZ,v4] l2cap-tester: Check compatible interval preferences
In-Reply-To: <e9181806a0382a9ed0312caaf39048c222476fc3.1795528108.git.cochcoder@proton.me>
References: <e9181806a0382a9ed0312caaf39048c222476fc3.1795528108.git.cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5033188016429185843==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [RFC,BlueZ,v4] l2cap-tester: Check compatible interval preferences
   Pull Request: https://github.com/bluez/bluez/pull/2905
   Created:      2026-11-24 19:54:37+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============5033188016429185843==--
