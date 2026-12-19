Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797644979;
	b=F+XYFNMw8oVZKG5ANuP7rRkCV8HN2Fb5XzlF0GWqWOsTfI+YnY6PsURHm8nCK4EI+CV+
	 bVGj3Gj0Lt9p0ndAUivDRXhjpr7rpCby70Z1NVaSbv+vbwQeOIK67D+KgUfrE6EVcX+1h
	 oN9SgIQtebXiPdB6COrrbSet8NriiHvMKU2WRo8CIYhd6c95A5anNjuvlAF1eJN9SqMc1
	 UMq/lpsWBR3ka8u8DIbcgJMf9kvnmbTq4MkU9L9S79uODskjIROsSK3i8H2nDKlkjYIAH
	 KRf+h7mDH8aXSVhsQbov6hmQv262oG4b+d2kX4k+OAiUaUnNqnJqgkg1F2wayGf3BhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ziMFDmcizVw/HKzX4CFbEQ+0h/nCHY1FKPAaX8g6rfw=;
	b=dLxRzpKidUs0XH87bWzmp8nhEGFDqZPLksPd6lLPGXHL322OK4y8BkL/xTCCnNKfzM0z
	 5Eu9L/6YkdKezUE2CWfXJL5gI4kQ7tW3kSxRWe3U0mduzHshqa3UxTnDEVz2v1qz9Bqr3
	 vvi4FQw+8yyrXE12tniHh28/180Z0/pnK21E5VOyas8z4Y+hwmCb/xSH2Dgzat5XUliQO
	 j2GihvihU5AmLyjMc8YiZErUTNva/+qJzWxt7gVaRq1osdYfzmlXNf+OdN8Z8cUpuKKJQ
	 HTQiIOfvq4Z2SeuhmGD4qDdLXl3KjDVTwAp2v0mYd/OUc0yMwS05iD1O3UkOmXyCzgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOcsiwXd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE91B606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 01:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE91B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOcsiwXd
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0464dd6b6so16018925ad.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 17:49:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797644978; cv=none;
        d=google.com; s=arc-20260327;
        b=gYv1SK1OUKGbX9cHpx9ft2AIbboJxoUBFuwd5J9FA46OnNwafVQrlC1SQz0rPCnZ4W
         +FOraic2L4ORg/kqWlYswhqxE9R4HJBxgmbgc9vR7Lh/GZO1YX+mqI86ZvuiiS4vLHHu
         NE1wNNSt0Qik0qFruFz6x3HfGHb5oHiV/LDoByWTyIM1Duc8RtkXIEWIg01bANlm2CJ9
         Ldcrh/OXT2Smkf7SSCaGEo+8Yh5SJ/OtFdRQcUfMpvQQSTuKiPjdxS8EIId7BPJiu3mY
         GiagJPgEwJ1zRdOMXN8TYaWxR/6V54lN6BMYNsh/7XEtVdZ1nrEM45FMV53B63/RJi0k
         9kAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ziMFDmcizVw/HKzX4CFbEQ+0h/nCHY1FKPAaX8g6rfw=;
        fh=K5bUY0/FiCgQZTOWNHuDHHJixUoAwcbi+RIYCpQuKow=;
        b=dUJzefmQZ13Jx25KMfiqbfuaAPJia32yxOYVEEOyy8S1ZDxCHtbyqQBaJk5Hbij732
         vB45tQOiuJLD8ySA3C7bHYgvniN/DOztfxj0mzV5VbljDvqeedVKxvlLceein6DV2nNH
         k1/iwjZyPoIWlxBPQBcf6b/Pah2CwDxj/ede6Qee78ve8xNxUrZ9E1musInD3/xZFBud
         iRMnEhJh2v7EKs3rtf0cY77bu8O9qsZ6jYVjgCO+yZae/HsS81f8h2+pDchHpswwyjmi
         YKwIZupOlze9GezSbTFLyuSFJF9TApO8K4kZAD8ms2zcMV/EUo0mHlmD/O9j73iYNk4b
         bOaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797644978; x=1798249778; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ziMFDmcizVw/HKzX4CFbEQ+0h/nCHY1FKPAaX8g6rfw=;
        b=ZOcsiwXdc6rR+DsJ7QhWhxijESPXhLBMH2RtaP5cazEn3ZjUOBnEtkIKLrNYZ59xUL
         OlIoLxqW4kFDcoxRym9H+09oQEgPzsE1aEXiVgkb/ELv3VaFufXKl8GSNk6ZZnQ3aUCh
         ykofrL9TQWOlUq+QP0WvqlF0lE+9qaE3P+hHb3rZguqzyQXSJ35mZzme6+NmExjUbjQg
         BTRyoATVjA/43onFQ7t5e7CM9cK561Ng6Fdl47v+WCv8RmhB7PVK+rqS2tpNaKK91YjE
         vK1Nju7cIkk7nbuzZyOzm8EdzH+nzsteo+EK68+0XCBhifnf9KgKe+bWjQHF/qmZjYbH
         BiyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644978; x=1798249778;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ziMFDmcizVw/HKzX4CFbEQ+0h/nCHY1FKPAaX8g6rfw=;
        b=mz5s6gkxUIfnz/n9Bcbq7rJKmtQ8jXrQmGmIQL6c2pmJcS552VmFmCvDvrWk5C0Gjh
         KaxpXof7TUfMNeTzdT9bejNa0aFbaDmRrT4UAdHincpluXH8Dpb3ahTrIrWjEVWImngp
         JbeUc6RYm8kT4DXQZVaDgHQ/kKrAreZ1gd+AkX6EuqJIIOV5Fkhl0K8YRE+xeetleCTc
         viW+DWT5V2dSY71FXp6bm63TN3y+PTjrWDkrMl4BPNvFpV0pw798hQrK0m7gd2SoUMx8
         9/HJljjYArZSgD+r4GQpjPr0DhWNIIlR8zy80DJvwLZoOpees3INFTJoUpCvcyjT2KG/
         7QMg==
X-Gm-Message-State: AB4q+uFej6W0WkMGpoNF+e4MZEZQVIf86+EA1iD45BQNuG+G/B511pY1
	oMLCMY7HghvC72nXd1lOQkG8zkCZ69yidcEGBiGq76lBGyS7S8qJxJRLJr1EMOSxxQfKMsN0BG4
	Q3eMNBq01mUhF4wLuTCwfXhtNBCO9fTN2bIRkFWA=
X-Gm-Gg: AZFdTZfx6gtQnncfQu+9jR4FyzUJ2mXt3/Dsb5BU+wlgu227w9D6rYNA6qNeLmQ4mBO
	W/UtipT1UPdUU3Wiv1WIuZsPM33r8rVG6tv+F1m3ItUYYfCLHUvWo/26rR5g15a6gbYaGE7dNCp
	KFVH3kntG/OVFPmn5W9w5iYC/S0sYEUHnqWFwVEFSpjs/D+IpQbUi6YOrQDwfTUfId0hhIroGNv
	5SgfjuCjaPKlYBJi8+0K1/csHXbmraENkcVaSdqw5LsVztpGuJpo9sCl5uYLJ0aVsC9OvtKEtNk
	pAg+DbxlNX1Ut/09y6BcIbVspR4pT7ZKrpHXt6ns7HTBjTI7GIREQWAXheRzALTENylnuQO3Ymi
	B/JI9C6mZUm93CzKDMLH7mmgI6T0mEdn960u8sjHDc20KVPpuW/cCCR9uaQ==
X-Received: by 2002:a17:903:2b0f:b0:2f4:992b:dbcf with SMTP id
 d9443c01a7336-2f58ccdf891mr2302315ad.52.1797644978035; Fri, 18 Dec 2026
 17:49:38 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179724805750.10628.2178519142543685700@gmail.com> <6b20fea9.0bb27a81.1e4d29.2976@mx.google.com>
In-Reply-To: <6b20fea9.0bb27a81.1e4d29.2976@mx.google.com>
From: Zheng Shuhao <viennaoffh@gmail.com>
Date: Sat, 19 Dec 2026 09:49:25 +0800
X-Gm-Features: Aa3M54oP8CE9CsFl4XbC1mb4KHB3k4_1RVQXRwzgeuRuD7cP5j0k9JqIkFBf_ZU
Message-ID: <CAK5gB1iAvzZ3DJOE1zo5VGipOdBi1Xf8r+8yWMz+GAowv+XzjA@mail.gmail.com>
Subject: Re: [v4] Bluetooth: RFCOMM: avoid HCI lock inversion
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>
Content-Type: text/plain; charset="UTF-8"

ping?
