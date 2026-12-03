Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320921;
	b=swDox2liHHCFZ8XpyS5pk7TcfSaig4/ucMzj11y96Y8rsKaX0zNpwampqd3FJRAPUne9
	 k9FrbyDz4V60Pn0T/V0AGYwjJq4db00l80rCF0FeFOlW1AjZSki3rdxCAidVfo93eIMf0
	 lTF99rjZeauifPd6NnmY28AJhfaBI1IQ23IEv6asus+yAe9WKvXPHsosf3B8H1eM3qHcx
	 dM4jQHhtZSiw59gnQBvzK3qgRlB7nNXtLDGMHu7g7DViWLCEx3fVrYbyxbCcCJ2Sfz92g
	 0DXkuEf2ACOXWJx6TegeHXnREF4gHEzTtMd3Sa6LIwL3hqDwg8arVL3Tnjfev8Zqydw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
	b=SbaPOwUyMbOI/x46rIs7tdEUSMCkxw2th5EBx83smeveRIKYnpFE2UdiuFmwDdHyj774
	 AuIHo+iHj9g9Le/VArWym0ElvD8YC61KnDVqfmD9I2OkeLmr5HzuDBavbqiPU+/MUEFRp
	 gSXku/EeYx89Xvsls0DU7ZxRrGknnRIT/5uZn82MJcSc/VWc6nTSVVb3rbUcGtw6Izq+G
	 AJT7x5aN2ppv8UWyBrm23pto0sdN+8Lquw/gWBgRA0ltX7MA18laCDWuCwYGa+3fkLZ3i
	 UfYiF3VKU+UByXXofPvpN5+cQzeeqXZu5QhLAmriHd9wGw03skB8yc7mYLZGu7Vfcvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IudOrov+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2714B606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 18:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2714B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IudOrov+
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b5981c4834so463037b3.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 10:02:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796320920; cv=none;
        d=google.com; s=arc-20260327;
        b=L+AEIQFomfJ+BiKpcrlU41RNrcP/pKtYsc0QCq0luXDHjmOnRElwhUZXNXDSaeYlgB
         ahbmliBNTVpzuP93gaLcg+jqU/dmSdOaJaBffThOMU/InXD/KxQcoLxjdL5Lv5JTnGrf
         xfgYL3cfzipzkkJIBAqhhTJiO19GJXbBFKegyW2INZfAF9qovjz3gtzdJfkZFwpB6CeU
         40cOPAycTxONRxzDPkrIYsDj95lOQqKjNDKGTObjPcTx/gz6J4qRZSWIPn4nC5CsyPpD
         ybZQskGnvhpBkPKO7C5HyOD647VqUcNFZdbZNvubzGe8Wxb1ghY7RrrA3Kk6q5ma28VY
         4YUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
        fh=LtZbx2yPjSdX3bAb5rGi2NpwNTe78fEBQ53Soz5nfFo=;
        b=RtYG+IUYkPfff3n4h/TVKg0pg3MCZdQ/NFfPcZDvZOc7/L8HB/7FVYlc8zKBm3QPgn
         cAiCrly8WYBRe0wVqALYE9RTn9vbmc50uNGVa1Mj87I3WdQfiIgJ/gogWlpGyY56klgd
         aWWzpbxAuFOyLj5KBPMqLgiwLMBYvRVq+43r/7cUoYeoKq75uPr+H3Xf9lMdy82iflxR
         2kuTKpqP05coY2QmkwupIAb7pSZE4JA7fU0fmUbl94B4rmlwuFY+zO3O/j30qH7JwsM3
         w4/wxPqFi4+QlwhUSjfpq+q1tE99Kh0LdFkXV7z8kaHER43QHZFBe0dagoGinlhU0wDP
         ew+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320920; x=1796925720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
        b=IudOrov+I0LLghl8kR8dlFDpmay+FakKTcDcnh4DiaWO+ZpSoq0pz6eKIgE0VChXA0
         MUa1zCyJ1xEAs4SeV6yuH3kdBGBq9jr6fs6sIinC8xwcMjZ60l0uNB9bspEnQN9ew6+Z
         8KeawPLQhSxelGh0uT8u675HxlcEfWKiBqmFMK4VawRaT4QOG3hJkmVeRGcfJiLKxbSM
         /jzLbqF7z5RiP1kn+btZMwBS+Anj8L5Ui5Lo2ErEHKYvzj3LJH6+P359GSypOIzuytPn
         JTHN+WU7BHMGXfAjsox3q2In5SDQLQqcCF4HBRpPjjMRi5pv2J5VD1X3D1T3K3pVHmU+
         VUDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320920; x=1796925720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jGw3gywtr+nE4CrYwJu4IYHhrW5QJ5ArM3rvvRg6tXA=;
        b=TNekbBKzKrhDQAD4KyH5ewH3Gum4SRu1EBxxIPK/io1sh3ASwfX7vgDjJLdIA/hpyf
         4710fojV2HYpms3agUTWpPmTTf5IuYtq/mRrnEb1ONrOUmsKBxngXiF6v6ZUd6mTdoP2
         ZrL8NLhGzsypO4tTvh9Vm3J/NwG65QaaNwpH8os+/4TKTPXFApiC68FNKyxAtDGEQyYf
         6GNkpKZtCNZSb0BNR0QTcRElUrrj3ZPCSYdJHbqRCREvV1p54+kHatTlt5R7B337umyO
         Q98LfYle8dQpthbXlPjMthXD4bOQBy91ZObmsSa0mDjs/dLhQB5dXTU7GTPvySp1Tkvi
         c1zA==
X-Forwarded-Encrypted: i=1; AL+hErFWn3K5iNpG6kA6zvOFmUQllaD1bgjwQmNgrrxaf2m8EicCsS2koZLcvVpQjKkz8XD0z6FVDqRoCgDIIvCBRqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+58bp1fnmoFgPC9bC5TQfiGITGHSQxLVklBF0csdSmjl6Rk0Fj
	TJJlSNhcZbybQ/ldXZmOpdUyl4p3krb/MY8cJekvjyNTrVxtx186/cFGBoWvkYkTAMXpqT4HmcS
	dtLz5uFGKla7bm+BBneK3s6QMR5otHE0=
X-Gm-Gg: AZFdTZe1LOPUZ85iYIAnsRu9Ce1si2vCZjD9aaSsOC4eZhYs1V1fn5QlnkBuVbGJ7fU
	+IIndrgk/b1ML2ptzhwymXC1TwI+b6W1gJCFPZ1tr1S403GyF6912wD6U34Q0PSfv690CjHmaM0
	5guGuHOAgjRL1X8R5GmQQELavxmcP8sjgsksxDy6leIKYFzderzcRiOY3AFZ5Y7y2RbcVDZQdz1
	7pNrN7atrHtSuzZTa45KGsJ0kcVTNBAPYFa2wYjmBxtpqjLxCeUEXiq6ZgODI+ds9BGDuZVE7/y
	yAnRGv5oTXOrH4ze4+eSjSGN282SEO+5e1fmB9pNDuVD4MKUk35rBAevl5neE8qQP+0Bxe/moCP
	X1TWD48EMJureKgiwbmPFr6hvrho4ogTdidVQs2zJpnoAi7o+XcsI3Bo3S2MUMOBfnG08pthdnW
	1S9mSprZAjv4p8rLXMJBy2Y16Nid/wwJtMpmG1jXtpkuhK5htGKK4xcz5z
X-Received: by 2002:a05:690c:a410:20b0:8b5:658b:3b4b with SMTP id
 00721157ae682-8b5658b5565mr99970247b3.43.1796320920126; Thu, 03 Dec 2026
 10:02:00 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com>
 <20261203175322.4123696-1-sashal@kernel.org>
In-Reply-To: <20261203175322.4123696-1-sashal@kernel.org>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 3 Dec 2026 13:01:48 -0500
X-Gm-Features: Aa3M54pgRh4XRm2-4ZC0_G0FuuX2QosBiADDUOYtR3fsJylcdc0jd2horfOU4i0
Message-ID: <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
To: Sasha Levin <sashal@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>, Ajay KV <ajay.k.v@intel.com>, Kiran K <kiran.k@intel.com>, 
	Rosen Penev <rosenp@gmail.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, linux-bluetooth@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sasha,

On Thu, Dec 3, 2026 at 12:53=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> On Thu, Dec 03, 2026 at 11:16:40AM -0500, Luiz Augusto von Dentz wrote:
> >Can you give some more context so I can try enabling it in our CI to
> >avoid committing new code with this problem. (No need to respin just
> >want a lead to enable this sort of errors in our CI).
>
> It just needs clang 23 or newer. CONFIG_WARN_CONTEXT_ANALYSIS depends on
> that and defaults to y, and drivers/bluetooth and net/bluetooth already
> have CONTEXT_ANALYSIS :=3D y in their Makefiles. They're warnings unless
> CONFIG_WERROR is set.

By clang 23 you mean LLVM=3D1 as well? There is a ton of other errors if
I enable CONFIG_WERROR so I assume this is just checking for new
errors in which case we need some sort of history to compare to.

> --
> Thanks,
> Sasha



--=20
Luiz Augusto von Dentz
